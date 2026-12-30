# Build parents

| Module | Artifact | Use |
|---|---|---|
| [parent](parent/pom.xml) | `com.ecommerce:ecommerce-build-parent` | Framework-neutral build policy. The AI application and non-Spring libraries use it. |
| [spring-parent](spring-parent/pom.xml) | `com.ecommerce:ecommerce-spring-parent` | Inherits the neutral parent and imports the Spring Boot and Spring Cloud BOMs. |

The root [pom.xml](../pom.xml) only aggregates these two. It is not their parent. Neither parent adds a dependency to a module.

## Requirements

- Eclipse Temurin `21.0.13.1+2`, selected with `JAVA_HOME`. The build rejects any other runtime.
- Maven through the Wrapper only. It downloads Maven `3.10.3` and checks its SHA-256 on first download.

## Version ownership and precedence

The neutral parent imports the JUnit and Mockito BOMs. The Spring parent additionally imports the Spring Boot and Spring Cloud BOMs, and a child's import takes precedence over its parent's. So in Spring modules the Boot BOM decides the JUnit and Mockito versions, not `junit.version` or `mockito.version`. They match today; check `dependency:tree` on every Boot upgrade.

Changing the required Java build means editing the literal in the Enforcer rules of the root and neutral parent POMs.

## Commands

Run from the repository root (`./mvnw` on Linux, `.\mvnw.cmd` in PowerShell).

| Command | Purpose |
|---|---|
| `./mvnw --version` | Actual Maven and JDK |
| `./mvnw validate` | Reactor and Enforcer rules |
| `./mvnw clean verify` | Standard verification |
| `bash scripts/bash/validate-maven-foundation.sh` | Static foundation checks |
| `bash scripts/bash/validate-maven-foundation.sh --fixtures` | Disposable positive and negative fixtures |

Build sequentially (no `-T`). On a memory-limited machine set `MAVEN_OPTS=-Xmx768m` for the session. Test JVMs use one fork and a 512 MB heap (`test.jvm.heap`).

## What a module gets

- Java 21 `--release`, UTF-8, no preview features, annotation processing off unless the module opts in.
- Surefire runs `*Test.java`; Failsafe runs `*IT.java`. A module with code and no unit test fails.
- JaCoCo requires 80% unit line coverage. Integration tests do not count towards it.
- Spotless checks Palantir format and never rewrites in `verify`.
- Enforcer rejects repositories, version ranges, third-party snapshots, convergence conflicts, JUnit below 6 and `*-service` artifacts as dependencies.
- Failsafe tests tagged `infrastructure` run only with `-Pintegration`.
- A deployable application declares the Spring Boot `repackage` goal itself. Nothing deploys automatically.
