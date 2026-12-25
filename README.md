<div align="center">

# Termdock

**Your agents. One connected team.**

Connect Claude Code, Codex and your other agents across computers. Let them hand off tasks, keep terminals running, and pick up the work from your phone.

Free · macOS & Windows · Bring your own AI CLIs and accounts

**Languages**: English | [繁體中文](README.zh-TW.md) | [日本語](README.ja.md)

[Download](https://github.com/termdock/termdock-issues/releases/latest) • [Documentation](https://termdock.com/docs) • [Report Issue](https://github.com/termdock/termdock-issues/issues) • [Discussions](https://github.com/termdock/termdock-issues/discussions)

</div>

---

> **About this repository:** Download releases, report issues, and join discussions here. The Termdock application is developed in a private repository.

## Coming next: Termdock 2.0

**2.0 is in development.** The desktop app moves from Electron to a native app written in Rust and drawn by the GPU. The goal is a lighter app that starts faster.

- **Your terminals stay where they are.** They already run in a background service written in Rust. The plan is to install 2.0 over your current version, like any other update.
- **The code editor gets simpler.** It is for reading files and small edits.
- **The Browser Panel goes away in 2.0.** Phone and browser access to your terminals stays.
- **1.30 is the last 1.x version with new features.** Until 2.0 is out, 1.x gets fixes only.

There is no release date yet. Follow the [roadmap](https://github.com/termdock/termdock-issues/issues/66) and the [Rust migration](https://github.com/termdock/termdock-issues/issues/67).

---

## Demo

[**Try the interactive demo**](https://termdock.com/en#product-demo) in your browser. No install needed.

---

## What is Termdock?

Termdock combines a terminal emulator, AI agent sessions, remote workspaces, and Git review in one desktop app. Use your own installed agents and accounts; model subscriptions are separate. Customize the workspace with your own background, themes, and fonts.

### Why Termdock?

- **Let agents hand off the work:** Claude Code implements, Codex reviews. Agents can open terminals, send each other tasks and follow the results.
- **Put every machine to work:** Connect your laptop and other computers. Run agents where the project lives and coordinate their terminals from one workspace.
- **Pick it up from your phone:** Switch terminals, type instructions and respond to your agents in a phone browser. No companion app required.
- **Keep work running:** A background service holds local and peer terminals. They keep running when you quit or update Termdock, while the host computer stays on and signed in. SSH terminals end with the app.
- **Check before you commit:** Review Git diffs, and use the code graph to see who calls the code an agent changed.
- **Make the terminal yours:** Choose themes, fonts and background images.
- **Private by design:** No telemetry and no Termdock servers. Your code, terminal output and settings stay on your own computers.

---

## Get started

1. [Download the latest release](https://github.com/termdock/termdock-issues/releases/latest) for macOS or Windows and install it.
2. Install and sign in to the AI CLI tools you want to use. Termdock does not include their accounts or subscriptions.
3. Open a project folder as a workspace, create a terminal, and start your agent. See the [getting started guide](https://termdock.com/docs/getting-started).

For version-specific changes, see the [latest release notes](https://github.com/termdock/termdock-issues/releases/latest).

---

## Privacy

- **We never read your code.** Termdock reads your files only on your own computer, for features like search and the code graph. Your code, terminal output, prompts, and account data are never sent to us.
- **No telemetry.** No analytics, no usage tracking, no crash upload. Crash dumps and diagnostic reports stay on your computer unless you choose to share them.
- **No Termdock servers.** We don't run any server that collects or stores user data. Termdock only downloads public files from GitHub: app updates, skill updates, and a model price list.

---

## What's new in 1.30

**The AST code index your agent uses just got better.** It was already there. Now one question returns the code, its callers, and its tests.

- **One question, one full answer.** An agent asks once in plain words and gets the source code, the callers and the tests together.
- **Code Graph uses far less memory.** The Code Graph MCP server is now a small native program: about 500 MiB → 26.5 MiB, measured on an Apple silicon Mac.
- **A bad link no longer freezes the app.** After a click on a missing path in a very large folder, the longest wait to type went from 44.2 s to 0.1 s.
- **Safer unsaved edits.** If you type in a file and close it right away, Termdock now always asks whether to save.

**1.30.1** writes far less to your disk: the record of agent conversations is saved only when something is new. See the [1.30.1 notes](https://github.com/termdock/termdock-issues/releases/tag/v1.30.1).

See the [release notes](https://github.com/termdock/termdock-issues/releases/tag/v1.30.0) for the full list and the notes on updating.

---

## Screenshots

*From the interactive demo on [termdock.com](https://termdock.com). The projects are examples.*

<div align="center">

### Parallel agents
*Claude Code, Codex and Antigravity CLI side by side in one window*

![Termdock with four terminal panes running Claude Code, Codex and Antigravity CLI](images/parallel-agents.jpg)

### Agent handoff
*Claude Code fixes a bug and asks Codex to review it. The review comes back to the same workspace.*

![Claude Code sends a review task to Codex in another Termdock pane](images/agent-handoff.jpg)

### Remote machines
*One workspace, with terminals on a Windows PC and another Mac*

![Termdock running terminals on two remote computers next to a local one](images/remote-machines.jpg)

### Git review
*Side-by-side diff with the Git graph and the list of changed files*

![Termdock Git review with a side-by-side diff, Git graph and changed files](images/git-review.jpg)

### Appearance
*Your own background, blur, overlay and font*

![Termdock with a custom background image behind the terminals](images/appearance.jpg)

</div>

---

## Features

### Run Claude Code, Codex, and Other AI Agents

Run supported agents such as **Claude Code, Codex, Antigravity CLI (agy), OpenCode, and GitLab Duo** in managed terminal sessions. Other command-line tools can also run in a terminal; agent-specific integrations vary by provider.

- **Agent Workstream:** After setting up hooks for a supported agent, review permission requests, questions, and plans in the desktop panel. See the [CLI guide](https://termdock.com/docs/cli) for setup.
- **Terminal API** — a local HTTP API for agents and scripts: create, control, and read terminal sessions (including headless ones), stream output in real time via SSE, authenticate with service tokens and rate limiting. [API Documentation](https://termdock.com/docs/terminal-api)
- **`termdock` CLI:** On macOS and Windows, install the command-line tool from Settings to create, attach, and follow sessions from shell scripts.
- **Voice input** via Whisper, **AI-generated commit messages** (BYOK), and installable **Claude Code Skills** for Termdock's AST and Terminal APIs

### Own the View

The agents may write the code, but the screen you stare at eight hours a day is yours. Put **your own image behind your terminal** — Termdock tints an automatic readability scrim from the picture's own colors, so the text stays crisp and the art stays visible.

- **Dynamic theme system** — dark mode, light mode, and per-theme accent colors across the entire app
- **Custom terminal fonts** — including custom font search paths beyond system locations
- **Translucent glass chrome** — unified across terminal panes and in-pane file viewers
- **Discord Rich Presence** — show Termdock activity in your Discord status

### A Terminal That Stays Fast

Agents produce a firehose of output. Termdock draws the terminal with **WebGL (GPU)** instead of laying out every cell in the DOM. WebGL is the default, and you can switch back to DOM rendering in Settings.

- **Session persistence:** Local and peer terminals can keep running through app quits, crashes, and updates while the host remains running and signed in. SSH terminals end with the app.
- **Split panes & tabs** — horizontal (Cmd+D) and vertical (Cmd+Shift+D) splits, drag-and-drop reordering, quick switching (Cmd+1–9), picture-in-picture mode
- **Dock parking** — drag a terminal you're not watching into the dock: no pane, no tab-strip slot, notifications keep piling up, and it's ready whenever you are
- **Background & headless terminals** — long-running shells keep full screen state without a visible pane

### Output You Can Actually Click

Every command's output range and working directory are tracked through shell integration (OSC 133), so file paths in your output just work: git diff prefixes are cleaned up, wrapped long paths are reassembled, and relative paths resolve against the directory the command actually ran in.

- **Listening port badges** — see which ports your workspace services are listening on, live in the sidebar, no more `lsof`
- **Host detection** — Termdock knows whether each session is local, over SSH, or inside a container

### Verify What the AI Wrote

"Done!" says the agent. Termdock helps you check. A **native Rust indexing pipeline** builds a code graph that goes beyond functions and classes — it understands your web framework — and maps any diff back to its blast radius.

- **Diff impact analysis** — a git diff maps onto the code graph and walks back to affected callers, so you know what the agent's change actually touches before you accept it
- **Framework route nodes** — routes in Express, Fastify, Koa, FastAPI, and Flask become first-class graph nodes, traceable from route to handler to middleware
- **Tree-sitter + LSP** across **13+ languages** — JavaScript, TypeScript, Python, Rust, Go, C, C++, Java, Ruby, PHP, Swift, and more
- **Code Graph MCP server** — a small native program that gives Claude Code, Codex, Cursor, and any MCP-compatible tool the source, callers, and tests in one answer

### Review Git Where You Work

The final check before you ship what the agent built — without bouncing to a browser. Termdock ships a **visual Git review surface**: three-pane layout with blame, cross-file navigation, and smooth handling of large files.

- **Twin Focus** — corresponding tokens highlight on both sides at once, so renames line up at a glance
- **Read-only merge / conflict review**, visual branch management, and colors that follow your theme

### Workspaces Without Ceremony

Drop a folder onto Termdock and you have a workspace. Tag it, and the sidebar and quick switcher (Cmd+P) group everything automatically.

- **File previews inside panes** — Markdown, code, JSON/YAML/XML, PDF, and images open in the same grid as terminals, with the same tabs and drag-and-drop rules
- Full-featured file explorer, fuzzy search with `*`/`?` wildcards, Markdown export to standalone HTML

### Work Across Machines

Your projects don't all live on one computer. Termdock mounts remote workspaces next to local ones — same grid, same tabs, same shortcuts.

- **LAN Peer Remote** — devices on the same network discover each other automatically; pair once, stay trusted, and mount shared workspaces over an end-to-end encrypted channel
- **SSH Remote Workspaces (Beta):** Connect to an SSH-reachable server and open its terminals in Termdock. SSH terminals end when the app closes.
- **Reconnect:** Brief disconnects can reconnect. The host computer must stay running and signed in for background terminals to persist.
- **Host stays in control** — sharing is off until enabled in Settings, unsafe roots are rejected, and inbound sessions are visible and individually terminable

### Use a Phone or Browser

Pair a phone or desktop browser on a trusted network to view and send input to local terminals. Browser access uses HTTP; use a trusted network and configure a VPN such as Tailscale for access from outside it. Browser clients do not include the desktop Workstream approval panel. [Browser access guide](https://termdock.com/docs/browser-access)

Termdock also supports remote terminal input, output, notifications, and screenshots through **Telegram or Discord**. [Remote control guide](https://termdock.com/docs/remote-control)

---

## Roadmap and Releases

The [public roadmap](https://github.com/termdock/termdock-issues/issues/66) shows what is done and what comes next, including 2.0. For shipped features, check the [release notes](https://github.com/termdock/termdock-issues/releases). Share ideas in [Discussions](https://github.com/termdock/termdock-issues/discussions).

---

## Download & Installation

### macOS — Homebrew (Recommended)

```bash
brew tap termdock/termdock-issues https://github.com/termdock/termdock-issues
brew install --cask termdock
```

### Manual Download

**Latest Release**: [Download Here](https://github.com/termdock/termdock-issues/releases/latest)

| Platform | File |
|---|---|
| macOS (Apple Silicon, recommended) | `Termdock-x.x.x-arm64.dmg` |
| macOS (Intel) | `Termdock-x.x.x.dmg` |
| Windows | `.exe` installer in the latest release |
| Linux | No public installer yet |

**macOS minimum:** macOS 12.0 or later, with an Intel or Apple Silicon Mac.

**macOS Installation**
1. Download the appropriate DMG for your Mac
2. Open the DMG file and drag Termdock to Applications folder
3. If macOS blocks the first launch, review the security message and confirm the release source before allowing it.

**Windows installation:** Download the `.exe` installer from the latest release, run it, and follow the setup prompts.

If the app or a terminal fails to start, include your Termdock version, operating system, and error details when [reporting an issue](https://github.com/termdock/termdock-issues/issues).

---

## Bug Reports & Feature Requests

Found a bug or have an idea? We'd love to hear from you!

[**Create an Issue**](https://github.com/termdock/termdock-issues/issues) | [**Start a Discussion**](https://github.com/termdock/termdock-issues/discussions)

### Before Reporting

- Check if the issue already exists
- Try the latest version
- Include:
  - OS and version (macOS / Windows)
  - Termdock version
  - Steps to reproduce
  - Error logs (if applicable)

---

## Community & Support

- **Issues**: [GitHub Issues](https://github.com/termdock/termdock-issues/issues)
- **Discussions**: [GitHub Discussions](https://github.com/termdock/termdock-issues/discussions)
- **Documentation**: [termdock.com/docs](https://termdock.com/docs)
- **Website**: [termdock.com](https://termdock.com)

---

## Stay Updated

Follow this repository to get notified of new releases:
1. Click **Watch** at the top
2. Select **Custom** → **Releases**

---

<div align="center">

**Termdock — let AI write the code; the view stays yours**

For developers who delegate the work, not the taste

[Website](https://termdock.com) • [Download](https://github.com/termdock/termdock-issues/releases/latest) • [Docs](https://termdock.com/docs)

</div>
