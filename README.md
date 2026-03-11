# My Neovim Setup 🚀

A modern, modular, and high-performance Neovim configuration built for **Computer Engineering**, **Algorithm Development**, and **AI-assisted coding**. 

This setup is optimized for server-side development and high-productivity workflows, featuring a transparent **TokyoNight Moon** aesthetic tailored for the **Kitty Terminal**.

## ✨ Key Features

* **Modern API:** Leverages Neovim 0.11+ `vim.lsp.config` for future-proof performance.
* **Modular Design:** Organized structure using [Lazy.nvim](https://github.com/folke/lazy.nvim).
* **LSP Power:** Full autocompletion and diagnostics for **C/C++, Python, Lua, HTML, and JS/TS**.
* **AI Integrated:** Built-in AI assistance via [Opencode.nvim](https://github.com/nickjvandyke/opencode.nvim) and [Snacks.nvim](https://github.com/folke/snacks.nvim).
* **Git Mastery:** Inline blame and diffs with **Gitsigns**, plus full repository management with **LazyGit**.
* **Minimalist UI:** Transparent backgrounds, custom status lines, and a sleek file explorer.

## 🛠️ Prerequisites

Ensure these are installed on your system for the best experience:

* **Neovim v0.11.0+**
* **Nerd Fonts** (e.g., JetBrainsMono Nerd Font)
* **Terminal:** [Kitty](https://sw.kovidgoyal.net/kitty/) (highly recommended for transparency support)
* **External Dependencies:** `lazygit`, `ripgrep`, `fd`, `clangd` (C/C++), `pyright` (Python).

## ⌨️ Keybindings

The **Leader** key is set to `Space`.

| Mapping | Action |
| :--- | :--- |
| `\` | Toggle Neo-tree Explorer |
| `<leader>ff` | Find Files (Fuzzy Search) |
| `<leader>fg` | Live Grep (Search text in project) |
| `<leader>gg` | Open LazyGit Interface |
| `gd` | Go to Definition |
| `K` | Hover Documentation / Type Info |
| `<C-.>` | Toggle AI Chat Panel |
| `<leader>oa` | Ask AI about selected code |

## 📂 Repository Structure

```text
 ~/.config/nvim
   lua
  │  config
  │ │  keymaps.lua
  │ │  lazy.lua
  │ └  options.lua
  └  plugins
    │  git.lua          -- Gitsigns + Lazygit
    │  lsp.lua
    │  neotree.lua
    │  telescope.lua
    │  treesitter.lua
    └  ui.lua           -- Tokyonight Moon + Transparency + Lualine
   .gitignore
  󰂺 README.md
   init.lua             -- Entry point
   lazy-lock.json
```

## 🚀 Installation

1. **Backup your current configuration:**
    ```bash
    mv ~/.config/nvim ~/.config/nvim.bak
    ```

2. **Clone this repository:**
    ```bash
    git clone [https://github.com/YOUR_USERNAME/my-neovim-setup.git](https://github.com/YOUR_USERNAME/my-neovim-setup.git) ~/.config/nvim
    ```

3. **Launch Neovim:**
    ```bash
    nvim
    ```
    *Lazy.nvim will automatically download and install all plugins on the first run.*

## 🖥️ Kitty Terminal Transparency

To match the screenshot aesthetics, add the following to your `kitty.conf`:

```conf
background_opacity 0.85
background_blur 1
```
