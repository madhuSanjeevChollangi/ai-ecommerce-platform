# Maven multi-module builds

Non-authoritative notes from D0-24.

- **Aggregation and inheritance are different.** The root POM selects modules; a parent POM shares configuration. Separating them lets the AI application avoid Spring policy.
- **The root does not inherit the neutral parent**, so plugin settings in the parent do not reach the root build.
- **BOM precedence:** a child's imported BOM beats one imported by its parent.
- **Plugin classloaders are isolated.** A safe application dependency says nothing about the libraries a build plugin loads; they need their own inventory and scan.
- **Monorepo does not mean shared deployment:** every service keeps its own version and packaging.

Rejected: one combined root-and-parent POM, a Spring parent for every module, and floating versions.
