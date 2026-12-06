# 🍺 Homebrew Tap 🍺

The homebrew tap for various tools.

## 🚀 Usage

First, tap the repository:

```bash
brew tap nicholaswilde/tap
```

Trust the tap:

```bash
brew trust --tap nicholaswilde/tap
```

Homebrew uses `brew trust` to authorize non-official third-party taps. Trusting this tap allows Homebrew to safely load and evaluate its formulae and commands without security warnings or restrictions. Trusted entries are stored in `~/.homebrew/trust.json` (or `$XDG_CONFIG_HOME/homebrew/trust.json`).

Then, install a formula:

```bash
brew install <formula>
```

## 📦 Available Formulas

- `adguardhome-mcp-rs`: 🛡️ A Rust implementation of an AdGuard Home MCP server 🤖
- `aria2-mcp-rs`: 🦀 A rust implementation of an aria2 MCP server. 🤖
- `changedetection-mcp-rs`: 🔄 A Rust implementation of a ChangeDetection.io MCP server 🤖
- `cook-docs`: A tool for automatically generating markdown documentation for cooklang recipes.
- `enstow`: 📦 Secret-aware dotfile manager combining stow symlinking with sops and age decryption in Rust 🦀
- `gatus-mcp-rs`: 🦀 A Rust implementation of a Gatus MCP server 🤖
- `mdfm`: 📄 jq for Markdown frontmatter: query, mutate, delete, and validate YAML and TOML frontmatter without modifying the Markdown body 🔧
- `proxmox-mcp-rs`: 🦀 A rust implementation of a proxmox MCP server. 🤖
- `pvectl`: 🖥️ A fast, agent-friendly Rust CLI for Proxmox VE 🦀
- `qbittorrent-mcp-rs`: 🧲 A qBittorrent MCP server written in Rust 🤖
- `recipes-mcp-rs`: 🍳 An MCP server that imports recipes 🤖
- `rescue-groups-mcp`: 🐶 An MCP server to interface with Rescue Groups written in Rust 🤖
- `side-eye-host`: USB Stat Monitor for Linux rig.
- `syncthing-mcp-rs`: 🔄 An MCP server written in Rust for controlling SyncThing 🤖
- `sysmqttd`: 📟 An ultra-lightweight system monitoring & GPIO actuation daemon in Rust with MQTT autodiscovery 📡
- `tfa`: 🔐 Fast, lightweight, and secure command-line Two-Factor Authentication (2FA/TOTP/HOTP) generator and manager in Rust 🦀

## 🛠️ Development

This project uses [Task](https://taskfile.dev/) for common development tasks.

### Auditing Formulas

Audit all formulas:
```bash
task audit
```

Audit a specific formula:
```bash
task audit:qbittorrent-mcp-rs
```

### Testing Formulas

Test all formulas:
```bash
task test
```

## :robot: Automation

This repository is configured to automatically audit, test, and update formulas. It utilizes custom Gemini commands to streamline maintenance:
- `add-formula`: Automates the creation of new formulas by fetching metadata and calculating checksums from GitHub.
- `update-formula`: Autonomously scans upstream repositories for new releases and updates formula versions and checksums.

## :balance_scale: License

​[Apache License 2.0](LICENSE)

## :writing_hand: Author

​This project was started in 2022 by [Nicholas Wilde][2].

[2]: <https://github.com/nicholaswilde/>
