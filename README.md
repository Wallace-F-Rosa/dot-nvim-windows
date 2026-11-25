# ⚡ My Neovim Configuration for Windows

This repository contains my personal, modular, and modern **Neovim** configuration optimized for Windows and fine-tuned for **Angular** (TypeScript), **Spring Boot** (Java), and **Python** development.

---

## 🛠️ What's Included?

- **Plugin Manager**: [Lazy.nvim](https://github.com/folke/lazy.nvim) (ultra-fast lazy loading).
- **Theme**: [Tokyo Night](https://github.com/folke/tokyonight.nvim) (Moon style).
- **Code Intelligence (LSP)**: Native autocompletion, linting, and formatting for Java, TypeScript, HTML, CSS, and Python (Pyright).
- **File Explorer**: [Neo-tree](https://github.com/nvim-neo-tree/neo-tree.nvim) sidebar with hidden and gitignored files visible.
- **Fuzzy Finder**: [Telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) for lightning-fast file and text searches.
- **Debugging**: [nvim-dap](https://github.com/mfussenegger/nvim-dap) ecosystem integration for stepping through Java, Web, and Python applications.
- **AI Assistant**: [CodeCompanion.nvim](https://github.com/olimorris/codecompanion.nvim) chat and inline edits via the Cursor CLI (`cursor_cli`) adapter.
- **GitHub Copilot**: [copilot.vim](https://github.com/github/copilot.vim) inline suggestions.
- **Which-key**: [which-key.nvim](https://github.com/folke/which-key.nvim) for discoverable leader keymaps.
- **Statusline**: [Lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) displaying active Git Branch, editing mode, and real-time Date/Time.

---

## 🚀 Installation Guide for Windows

Run the following commands in a **PowerShell** window to install system dependencies and deploy this configuration.

### 1. Install System Dependencies
Open PowerShell as Administrator and run the following command to install Neovim and required CLI utilities via `winget`:

```powershell
winget install Neovim.Neovim Git.Git OpenJS.NodeJS.LTS BurntSushi.Ripgrep.MSVC Python.Python.3.11
```

> 💡 **Java / Spring Boot Note**: Make sure you have **JDK 17 or higher** installed on your system and mapped correctly to your `JAVA_HOME` environment variable.

> 💡 **GitHub SSH Note**: Lazy.nvim bootstraps by cloning over SSH (`git@github.com:folke/lazy.nvim.git`). Ensure your GitHub SSH key is set up before the first Neovim launch.

> 💡 **Python Debugging Note**: Install Debugpy in the environment you use to run Python (`pip install debugpy`). The DAP config prefers a project `venv` or `.venv` when present.

### 2. Install a Nerd Font (Required for Icons)
To display icons correctly in the statusline, file picker, and debugger, you must use a patched font:
1. Download and install [JetBrainsMono Nerd Font](https://github.com/jetbrains/jetbrainsmono).
2. Configure your terminal (e.g., **Windows Terminal**) to use the newly installed font.

### 3. Clone This Repository
Navigate to the default Neovim configuration directory on Windows and clone your repository:

```powershell
# Navigate to system local app data
cd \$env:LOCALAPPDATA

# Safely remove any existing default nvim directory
Remove-Item -Recurse -Force .\nvim

# Clone this configuration (Replace with YOUR actual repository URL)
git clone <YOUR_REPOSITORY_URL> nvim
```

### 4. Initialize the Editor
Launch Neovim from your terminal:

```powershell
nvim
```
**Lazy.nvim** will boot up, scan your modular files, and automatically download all core plugins.

### 5. Install Language Servers (LSP) & Debuggers (DAP)
Once Neovim is open, type the following command to open the package installer UI:
```vim
:Mason
```
Ensure the following packages successfully finish installing in the background:
- **LSP**: `angularls`, `ts_ls`, `jdtls`, `html`, `cssls`, `pyright`
- **DAP (Tab 4)**: `js-debug-adapter`, `java-debug-adapter`
- **Python DAP**: Debugpy is started via `python -m debugpy` (install with `pip`, not Mason)

### 6. Set Up AI Tools
- **CodeCompanion (Cursor CLI)**: Install the Cursor CLI `agent` command, then run `agent login`. Chat and inline interactions use the `cursor_cli` adapter.
- **GitHub Copilot**: After plugins load, run `:Copilot setup` and complete the browser authentication flow.

---

## ⌨️ Keybindings Reference

### 📂 File Explorer (Neo-tree)
- `<Space> + e` : Toggle the Neo-tree file explorer sidebar.

### 🔍 Search & Discovery (Telescope)
- `<Space> + f + f` : Find files by name across the project workspace.
- `<Space> + f + g` : Live grep text strings inside files (powered by `ripgrep`).
- `<Space> + f + b` : Browse and switch between actively open file buffers.
- `<Space> + f + h` : Search Neovim help tags.
- `<Space> + f + k` : Search keymaps (cheatsheet).

### ⌨️ Which-key
- `<Space> + ?` : Show buffer-local keymaps.

### 🖥️ Terminal
- `<Esc><Esc>` : Leave terminal mode.

### 🐛 Code Debugging (DAP)
- `<Space> + b` : Toggle a Ponto de Parada (Breakpoint 🔴) on the current line.
- `<F5>` : Start or Continue a debug session.
- `<F10>` : Step Over the current line.
- `<F11>` : Step Into a method/function call.
- `<F12>` : Step Out of a method/function call.
- `<Space> + u + i` : Toggle the debugging visual panel dashboard manually.

### 🤖 AI (CodeCompanion)
No custom global AI keymaps are defined in this config. Use the built-in commands:
- `:CodeCompanionChat` : Open or toggle the chat buffer.
- `:CodeCompanion` : Run an inline edit on the current buffer (or selection).
- `:CodeCompanionActions` : Open the CodeCompanion action palette.
