# Java/Vue Startup Codex Skill

Codex skill for starting, compiling, and smoke-verifying Java/Spring Boot backends with Vue/Vite frontends, especially on Windows development machines.

The skill keeps secrets out of files, favors project scripts, and records practical checks for Maven, pnpm, ports, hash routes, and login-gated UI verification.

## Install

Copy this folder to your Codex skills directory:

```powershell
Copy-Item -Recurse .\java-vue-startup "$env:USERPROFILE\.codex\skills\java-vue-startup"
```

Restart Codex so the skill is discoverable.

## Use

Invoke explicitly:

```text
$java-vue-startup start and verify this Java backend plus Vue frontend
```

## Validate

```powershell
python <path-to-skill-creator>\scripts\quick_validate.py .\java-vue-startup
```

If PyYAML is missing, install it in your Python environment or use a Python runtime that already includes it.
