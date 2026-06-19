# Vue and Vite Startup Reference

Use this reference when starting or verifying Vue/Vite frontends.

## Discovery Checklist

- Read `package.json`, workspace config, and project docs.
- Identify package manager and expected version:
  - pnpm workspace filter
  - npm/yarn fallback
  - Corepack constraints
- Identify app package:
  - `apps/admin`
  - `packages/*`
  - route aliases like `#/`
- Identify dev port and proxy target.

## Prefer Project Scripts

Use the project script first:

```powershell
Set-Location '<repo>\<frontend-root>'
pnpm -F '<app-package>' run dev
```

If `pnpm` is not in PATH, use the known Node/pnpm path from project or environment docs.

## Direct Vite Fallback

Only use direct Vite when the project script is unavailable. Some projects inspect `npm_lifecycle_script`.

```powershell
$env:npm_lifecycle_script='vite --mode development'
Set-Location '<repo>\<frontend-app>'
& '<repo>\<frontend-root>\node_modules\.bin\vite.CMD' --mode development
```

## Verification

Check the actual port. Vite may move from `3000` to `3001` when occupied.

```powershell
Invoke-WebRequest -UseBasicParsing -Uri 'http://localhost:<port>' -TimeoutSec 5
Invoke-WebRequest -UseBasicParsing -Uri 'http://localhost:<port>/src/<changed-file>.vue' -TimeoutSec 5
```

For UI tasks, prefer a browser pass:

- login if needed
- navigate to the hash route, for example `/#/quality/workbench`
- check key visible text
- click any changed dialog/detail action
- capture a screenshot if layout matters

## Typecheck and Build Noise

Full repo typecheck may fail due to existing debt. When the task is scoped, filter diagnostics:

```powershell
pnpm -F '<app-package>' typecheck 2>&1 | Select-String -Pattern '<touched-path>'
```

If full typecheck is too noisy or slow, use Vite module reachability plus browser verification. Do not call that equivalent to a clean typecheck.
