# Java/Vue Startup Codex Skill

[中文](#中文) | [English](#english)

## 中文

`java-vue-startup` 是一个 Codex Skill，用来帮助 AI Agent 更稳定地启动、编译和验证 Java/Spring Boot 后端与 Vue/Vite 前端项目。它尤其适合 Windows 本地开发环境、公司内部 Maven 仓库、pnpm/Vite、多端口联调、登录态页面验证这类容易反复踩坑的项目。

### 它解决什么问题

很多全栈项目不是代码本身难，而是每次新会话都要重新确认这些细节：

- JDK 到底用 8、17 还是 21
- Maven 命令在哪，settings 文件是哪一个，本地仓库怎么指定
- Spring Boot 应该在根目录启动，还是进入真正的 boot 模块启动
- 数据库、Redis、MinIO、内网服务失败时，哪些是环境问题，哪些才是代码问题
- 前端应该用 pnpm script，还是直接 vite
- Vite 自动换端口后，页面到底在哪个地址
- hash 路由、登录态、接口 token、页面截图怎么验证
- 全量 typecheck/build 有历史噪音时，怎么判断本次改动有没有问题

这个 Skill 把这些启动和验证经验沉淀成一套可复用流程，让后续 Agent 不用每次从零摸索。

### 核心功能

- 读取项目启动约定：优先看 `AGENTS.md`、环境事实表、ops log、README 和构建文件。
- 识别 Java 后端事实：JDK、Maven/Gradle、settings、本地仓库、boot 模块、端口、profile、环境变量。
- 识别 Vue 前端事实：pnpm/npm/yarn、workspace filter、Vite dev 命令、端口、代理、hash 路由。
- 后端先编译再启动：避免为普通代码问题反复等待完整 Spring Boot 启动。
- 前端优先项目脚本：避免直接调用 `vite.cmd` 导致项目自定义环境解析失败。
- 端口和 HTTP 快速探测：内置 PowerShell 脚本检查常见后端/前端端口和 URL。
- 登录态页面验证：提醒 Agent 用浏览器进入 hash 路由、检查关键文本、点击详情弹窗、必要时截图。
- 噪音隔离：当全量 typecheck/build 被历史问题淹没时，先过滤到本次改动路径。
- 安全边界：数据库密码、token、内部地址等敏感信息只走环境变量或用户会话，不写入代码和公开文档。

### 优点

- **节省时间**：把“启动太久、端口不对、Maven 参数错、Vite 直接跑失败”等经验变成固定流程。
- **减少误判**：区分 compile 失败、环境依赖失败、认证失败、页面路由失败，不把所有问题都当代码 bug。
- **适合交接**：新 Agent 或新研发可以按 Skill 流程检查项目，不必翻旧会话。
- **验证更实在**：不只说“应该可以”，而是要求端口、HTTP、日志、页面文本、截图等可观察证据。
- **可跨项目复用**：核心流程是通用的，具体 JDK/Maven/Node 路径从项目文档或环境事实表读取。

### 适用场景

- “帮我启动后端和前端验证一下”
- “IDEA 能启动，命令行为啥不行”
- “前端已经启动了，帮我看页面”
- “后端启动太慢，先确认代码有没有问题”
- “Vite 端口变了，页面路由打不开”
- “全量 typecheck 一堆旧错误，判断这次改动有没有新增错误”
- “把本项目启动经验写成可复用流程”

### 安装

复制整个 skill 目录到 Codex skills 目录：

```powershell
Copy-Item -Recurse .\java-vue-startup "$env:USERPROFILE\.codex\skills\java-vue-startup"
```

然后重启 Codex，让 Skill 被重新发现。

### 使用

显式调用：

```text
$java-vue-startup 启动并验证这个 Java 后端和 Vue 前端
```

也可以这样说：

```text
用 $java-vue-startup 检查本项目后端 compile、前端 Vite 页面和端口状态
```

### 内置脚本

检查常见端口和 URL：

```powershell
powershell -ExecutionPolicy Bypass `
  -File .\scripts\check-local-services.ps1 `
  -Ports 18080 3000 3001 `
  -Urls http://localhost:3000 http://localhost:18080
```

输出示例：

```text
PORT 18080 LISTENING owners=12345
PORT 3000 LISTENING owners=23456
HTTP http://localhost:3000 200
HTTP http://localhost:18080 200
```

### 验证 Skill

```powershell
python <path-to-skill-creator>\scripts\quick_validate.py .\java-vue-startup
```

如果缺少 PyYAML，请给当前 Python 环境安装 PyYAML，或换用已安装 PyYAML 的 Python 运行时。

### 目录结构

```text
java-vue-startup/
  SKILL.md
  agents/
    openai.yaml
  references/
    springboot-maven.md
    vue-vite.md
  scripts/
    check-local-services.ps1
```

### 安全说明

这个 Skill 不应该包含真实数据库密码、token、内网账号或用户私有凭据。涉及敏感信息时，Agent 应从当前会话、环境变量或本机安全配置读取，并避免写入仓库。

## English

`java-vue-startup` is a Codex Skill for starting, compiling, and smoke-verifying Java/Spring Boot backends together with Vue/Vite frontends.

It is designed for local development workflows where startup often fails because of toolchain and environment details rather than application code: JDK versions, Maven settings, local repositories, pnpm/Vite scripts, occupied ports, hash routes, login-gated pages, and noisy full-repo typechecks.

### Features

- Read project guidance before running commands.
- Identify JDK, Maven/Gradle, boot module, ports, profiles, and required environment variables.
- Compile backend modules before waiting for full Spring Boot startup.
- Prefer frontend package-manager scripts over direct Vite calls.
- Check local ports and HTTP endpoints with a bundled PowerShell helper.
- Verify UI routes with browser checks when login or layout matters.
- Filter typecheck/build noise to touched paths.
- Keep secrets in environment variables, never in committed files.

### Install

```powershell
Copy-Item -Recurse .\java-vue-startup "$env:USERPROFILE\.codex\skills\java-vue-startup"
```

Restart Codex so the skill is discoverable.

### Use

```text
$java-vue-startup start and verify this Java backend plus Vue frontend
```

### Validate

```powershell
python <path-to-skill-creator>\scripts\quick_validate.py .\java-vue-startup
```

If PyYAML is missing, install it in your Python environment or use a Python runtime that already includes it.
