#!/usr/bin/env bash
# Downloads one approved tool into an empty directory and verifies it before use. Fails closed.
# Usage: install-toolchain.sh temurin|trivy <destination-directory>
# Prints the path to use on the last line: JAVA_HOME for temurin, the binary for trivy.
# Nothing is installed globally and no environment variable outside this process is changed.
# trivy needs the GitHub CLI (gh) with a read token in GH_TOKEN to verify the release attestation.
set -euo pipefail
export LC_ALL=C

die() { echo "ERROR $1" >&2; exit 2; }
[ $# -eq 2 ] || die "usage: install-toolchain.sh temurin|trivy <destination-directory>"
tool="$1"
mkdir -p "$2"
dest="$(cd "$2" && pwd)"
[ -z "$(ls -A "$dest")" ] || die "destination is not empty: $dest"

case "$(uname -s)" in
  Linux) os=linux ;;
  MINGW* | MSYS*) os=windows ;;
  *) die "unsupported operating system" ;;
esac

fetch() { curl -fsSL --proto '=https' --retry 3 -o "$2" "$1"; }
checksum() { [ "$(sha256sum "$1" | cut -c1-64)" = "$2" ] || die "SHA-256 mismatch: ${1##*/}"; echo "verified SHA-256 ${1##*/}" >&2; }

# Zip files occur only on Windows. Git Bash does not always include unzip, so use the tar that ships with Windows.
zip_tar() { "$(cygpath -S)/tar.exe" "$@"; }

# Reject absolute paths, drive letters and parent references before anything is extracted.
safe_entries() {
  local list
  case "$1" in
    *.zip) list="$(zip_tar -tf "$(cygpath -w "$1")" | tr -d '\r')" ;;
    *) list="$(tar -tzf "$1")" ;;
  esac
  [ -n "$list" ] || die "empty archive: ${1##*/}"
  ! grep -qE '^([\\/]|[A-Za-z]:)|(^|[\\/])\.\.([\\/]|$)' <<<"$list" || die "unsafe path in archive: ${1##*/}"
}

extract() { # archive target
  safe_entries "$1"
  mkdir -p "$2"
  case "$1" in
    *.zip) zip_tar -xf "$(cygpath -w "$1")" -C "$(cygpath -w "$2")" ;;
    *) tar -xzf "$1" -C "$2" ;;
  esac
}

temurin() {
  local base='https://github.com/adoptium/temurin21-binaries/releases/download/jdk-21.0.13.1%2B2'
  local key_url='https://packages.adoptium.net/artifactory/api/gpg/key/public'
  local fingerprint=3B04D753C9050D9A5D343F39843C48A565F8F04B
  local file sum status home
  if [ "$os" = linux ]; then
    file=OpenJDK21U-jdk_x64_linux_hotspot_21.0.13.1_2.tar.gz
    sum=bb8a93f9ae6e7a693b2b721e85dbeff26ae1a77447985a8d7afcdd9c7cf6222e
  else
    file=OpenJDK21U-jdk_x64_windows_hotspot_21.0.13.1_2.zip
    sum=bbebea1469996b276683c9299c227b294f85c847039c82633218186a4ad4fbf2
  fi
  fetch "$base/$file" "$dest/$file"
  checksum "$dest/$file" "$sum"
  fetch "$base/$file.sig" "$dest/$file.sig"
  fetch "$key_url" "$dest/signing-key.asc"
  # A throwaway keyring: the signature must come from exactly the expected key.
  export GNUPGHOME
  GNUPGHOME="$(mktemp -d)"
  gpg --batch --quiet --import "$dest/signing-key.asc" 2>/dev/null || die "cannot import the signing key"
  status="$(gpg --batch --status-fd 1 --verify "$dest/$file.sig" "$dest/$file" 2>/dev/null)" || die "signature verification failed"
  grep -q "^\[GNUPG:\] VALIDSIG $fingerprint " <<<"$status" || die "signature is not from $fingerprint"
  ! grep -qE '^\[GNUPG:\] (BADSIG|REVKEYSIG|EXPKEYSIG|EXPSIG)' <<<"$status" || die "signature or key is bad, revoked or expired"
  echo "verified signature $fingerprint" >&2
  gpgconf --kill all 2>/dev/null || true
  rm -rf -- "$GNUPGHOME"
  extract "$dest/$file" "$dest/jdk"
  home="$dest/jdk/jdk-21.0.13.1+2"
  [ -x "$home/bin/java" ] || die "java not found after extraction"
  "$home/bin/java" -XshowSettings:properties -version 2>&1 | tr -d '\r' >"$dest/java.txt"
  grep -q 'java.runtime.version = 21\.0\.13\.1+2-LTS$' "$dest/java.txt" || die "unexpected Java runtime version"
  grep -q 'java.vendor = Eclipse Adoptium$' "$dest/java.txt" || die "unexpected Java vendor"
  "$home/bin/javac" -version 2>&1 | tr -d '\r' | grep -qx 'javac 21\.0\.13\.1' || die "unexpected compiler version"
  [ "$os" = windows ] && home="$(cygpath -m "$home")"
  echo "$home"
}

trivy() {
  local version=0.77.0 file sum bin
  if [ "$os" = linux ]; then
    file="trivy_${version}_Linux-64bit.tar.gz"
    sum=c9504e6ff8184b91e8e7266c84ad8538f76347f1e5488e07cb083855883cd9a6
    bin=trivy
  else
    file="trivy_${version}_windows-64bit.zip"
    sum=a9edb7f1fa8cc1617368dc9012a949448f37e0649f3995028bf15d0915115ceb
    bin=trivy.exe
  fi
  fetch "https://github.com/aquasecurity/trivy/releases/download/v$version/$file" "$dest/$file"
  checksum "$dest/$file" "$sum"
  # The release is immutable; its attestation is signed by GitHub and binds the asset to the release.
  command -v gh >/dev/null 2>&1 || die "gh is required to verify the release attestation"
  gh release verify-asset "v$version" "$dest/$file" -R aquasecurity/trivy >&2 || die "release attestation verification failed"
  extract "$dest/$file" "$dest/bin"
  [ "$("$dest/bin/$bin" --version 2>/dev/null | tr -d '\r' | awk '/^Version:/ {print $2}')" = "$version" ] || die "unexpected Trivy version"
  [ "$os" = windows ] && { echo "$(cygpath -m "$dest/bin/$bin")"; return; }
  echo "$dest/bin/$bin"
}

case "$tool" in
  temurin) temurin ;;
  trivy) trivy ;;
  *) die "unknown tool: $tool" ;;
esac
