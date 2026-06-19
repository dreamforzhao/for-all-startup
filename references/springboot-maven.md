# Spring Boot and Maven Startup Reference

Use this reference when starting or debugging Java/Spring Boot backends.

## Discovery Checklist

- Find the real boot module:
  - `pom.xml` with `spring-boot-maven-plugin`
  - application class with `SpringApplication.run`
  - docs or scripts naming the backend directory
- Find Java version:
  - `maven-compiler-plugin`
  - `java.version`
  - Spring Boot major version
  - project docs
- Find Maven settings and local repo:
  - company projects often require a custom `settings.xml`
  - local repositories avoid repeated downloads

## Compile First

For multi-module Maven projects, prefer:

```powershell
$env:JAVA_HOME='<jdk-home>'
$env:Path="$env:JAVA_HOME\bin;$env:Path"
& '<mvn.cmd>' -s '<settings.xml>' "-Dmaven.repo.local=<local-repo>" -pl '<boot-module>' -am -DskipTests compile
```

If compile passes, startup failures are more likely environment/config/runtime problems.

## Spring Boot Run

Run from the boot module unless project docs say otherwise:

```powershell
Set-Location '<repo>\<boot-module>'
$env:JAVA_HOME='<jdk-home>'
$env:Path="$env:JAVA_HOME\bin;$env:Path"
$env:MYSQL_PASSWORD='<from-user-or-secret-store>'
& '<mvn.cmd>' -s '<settings.xml>' "-Dmaven.repo.local=<local-repo>" -DskipTests spring-boot:run
```

If the plugin version must be pinned:

```powershell
& '<mvn.cmd>' -s '<settings.xml>' "-Dmaven.repo.local=<local-repo>" -DskipTests org.springframework.boot:spring-boot-maven-plugin:<version>:run
```

## Common Failure Patterns

- Wrong directory: Maven runs parent POM and no boot app starts.
- Wrong JDK: class version errors, plugin errors, or dependency incompatibility.
- Missing internal network: Redis, DB, MinIO, registry, or internal HTTP clients fail.
- MySQL 8 public key error: add `allowPublicKeyRetrieval=true` temporarily; do not commit secrets.
- Password mismatch: override with env vars instead of editing config.
- Slow startup: record the latest milestone instead of waiting blindly.

## Verification

Use at least one of:

```powershell
Invoke-WebRequest -UseBasicParsing -Uri 'http://localhost:<port>' -TimeoutSec 5
Get-NetTCPConnection -LocalPort <port> -ErrorAction SilentlyContinue
netstat -ano | findstr :<port>
```

For API endpoints requiring auth, log in and send the required token/header. Do not treat `401/403` as service-down when the root page or health endpoint responds.
