---
name: java-vue-startup
description: Start, compile, and verify Java/Spring Boot backends together with Vue/Vite frontends in local development, especially on Windows projects with Maven, pnpm, fixed ports, hash routes, environment-specific secrets, slow startup, or repeated startup pitfalls. Use when asked to run, debug, document, or streamline backend/frontend startup and smoke verification.
---

# Java/Vue Startup

Use this skill to start and verify a Java backend plus Vue/Vite frontend without rediscovering local toolchain, port, profile, Maven, pnpm, and login-routing traps.

## Workflow

1. Read project guidance before commands:
   - `AGENTS.md`
   - project docs named like `global-env.md`, `codex-ops-log.md`, `README.md`, or startup docs
   - backend/frontend package or build files
2. Identify facts, do not guess:
   - Java/JDK version and `JAVA_HOME`
   - Maven/Gradle command, settings file, and local repository
   - backend module directory and port
   - frontend package manager, workspace filter, app directory, and dev port
   - required env vars such as DB password, profile, Redis URL, or API base URL
3. Prefer compile/build smoke checks before full startup:
   - backend: run module-level compile first
   - frontend: check Vite module reachability or SFC parse if full typecheck is noisy
4. Start only what is needed:
   - if the user already started services, verify them first instead of starting duplicates
   - if a port is occupied, identify whether it is the intended service before starting another one
5. Verify with observable evidence:
   - port listener or HTTP `200`
   - backend log reaches started state
   - frontend route loads after login if required
   - screenshots or browser text checks for UI work
6. Stop only processes started for the current task, unless the user asks otherwise.

## Backend Rules

- Enter the actual boot module before running Spring Boot plugins.
- Do not run a Spring Boot plugin from a parent/root POM unless the project says so.
- Quote fragile Maven arguments in PowerShell, especially `"-Dmaven.repo.local=..."`.
- Put secrets in environment variables, not source files, docs, or shell history examples.
- If startup is slow, capture the first meaningful milestone:
  - Tomcat port initialized
  - datasource initialized
  - application started
  - fatal exception and root cause

Read `references/springboot-maven.md` when Maven/Spring Boot startup details matter.

## Frontend Rules

- Prefer the project package-manager script over direct `vite.cmd`.
- If calling Vite directly, ensure project-specific env assumptions such as `npm_lifecycle_script` are satisfied.
- Treat full repo typecheck failures as possibly pre-existing; filter diagnostics to touched paths.
- For hash routers, verify routes like `http://localhost:<port>/#/path`.
- If login is required, verify with a real browser automation pass when possible.

Read `references/vue-vite.md` when Vue/Vite startup or UI smoke verification matters.

## Windows Command Tips

- Prefer `.cmd` entrypoints and PowerShell-native commands.
- Avoid long ad-hoc background command strings when the project has a checked-in start script.
- Use log files for background servers and inspect the last lines before claiming success.
- Use `scripts/check-local-services.ps1` to check common ports and HTTP endpoints.

## Reporting

When reporting results, include:

- what command or script was used
- actual port and URL
- whether login was required
- what verification passed
- what remains unverified or blocked

Never claim full startup success from a compile-only check.
