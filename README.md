A collection of random scripts and commands to speed up my workflows

## macOS setup

Install the Xcode Command Line Tools with `xcode-select --install`, then run `setup/macos/all.sh` from the repository root. Reopen Terminal afterward. Some preferences take effect when you relaunch an app or sign in again.

You can also run each script in `setup/macos/` separately.

| Script | What it does |
| --- | --- |
| `install-dev.sh` | Sets up Homebrew, CLI tools, Vite+ with Node LTS, Oh My Zsh and Powerlevel10k. |
| `git-scripts.sh` | Copies Git helpers to `~/gitscripts` and adds the directory to PATH. |
| `git-defaults.sh` | Sets new repos to `main`, sorts branches by recency, prunes stale remote branches, keeps local tags, requires fast-forward pulls and remembers conflict resolutions. Offers GitHub sign-in to fill missing author details. |
| `git-functions.sh` | Installs the first-push confirmation and the `gbr` and `gwcd` pickers. |
| `apps.sh` | Installs core apps. Missing optional apps start selected in Gum. Use Space to toggle, Ctrl+A to select all and Enter to confirm. |
| `vscode.sh` | Restores editor settings and installs missing extensions. C# Dev Kit is opt-in. |
| `raycast.sh` | Opens a private export for import or checks which extensions are present. |
| `terminal.sh` | Imports Clear Dark and sets it as the startup and default Terminal profile. Other profiles are preserved. |
| `dock-cleanup.sh` | Asks before replacing pinned apps and clearing pinned folders. Enter keeps the current layout. Missing apps are skipped. |
| `system-tweaks.sh` | Applies dark mode, key repeat on hold, Finder and typing preferences, Dock behavior, window tiling and battery percentage. Restarts the Dock, Finder, WindowManager and Control Center. |

### VS Code

On a fresh install, setup copies [the saved settings](configs/vscode/settings.json) into the default profile. If you already have custom settings, compare the files and merge any changes you want. Existing extensions stay installed.

The defaults include Prettier, ESLint, Vue, Stylelint, Sass, Iconify, GitHub Pull Requests, Codex, Rainbow CSV, PDF, SQL tagged template literals, Python, Pylance, Black Formatter, Go and rust-analyzer. Press Enter to skip C# Dev Kit. Without a terminal the installer skips it automatically.

### Raycast

1. Before retiring the old Mac, run **Export Settings & Data** in Raycast. Save the encrypted `.rayconfig` outside the repo and keep the passphrase in your password manager. The export may include private clipboard history and chats.
2. On the new Mac, run `setup/macos/raycast.sh "/path/to/backup.rayconfig"` or set `RAYCAST_BACKUP` to that path when running `setup/macos/all.sh`. Finish the [import in Raycast](https://manual.raycast.com/import-export). Select settings, aliases and hotkeys, window layouts, extensions, Quicklinks and Snippets as available. Skip any history you don't need.
3. Run `setup/macos/raycast.sh` without a backup to check for Visual Studio Code, GitHub, Firefox Tabs, Mozilla Firefox, Slack and Typer. The check only reads local extension manifests.

### Shell and Terminal

The installer adds a source line to `~/.zshrc` for `~/.config/personal-cli-utilities/shell.zsh`. Edit `configs/shell.zsh` in this repo to change the managed settings. The installer leaves existing `~/.p10k.zsh` customizations in place. The saved prompt uses two lines and the Clear Dark profile uses 12-point SF Mono in a 120 × 30 window.

Oh My Zsh loads Git, fzf, autosuggestions and syntax highlighting. Use Ctrl+R for history, Ctrl+T for files, and Esc then C to choose a directory. Option+C also works when Terminal sends Option as Meta.

Finder opens in columns, shows hidden files, extensions, the path bar and status bar, and searches the current folder first. The setup disables extension-change warnings, smart quotes, smart dashes and automatic spelling correction. It leaves keyboard speed and Dock icon size alone.

## Git Scripts:

### `git what`

Prints the last n branches that have been checked out in case you forget the names of the branches you were working on in repos with lots of branches. Defaults to the last 5 branches.

### `git default`

Checks out the default branch for `origin`. Pass a remote name to use a different remote: `git default upstream`.
Use `git default --print-only` (or `git default -p`) to print the resolved default branch without changing the current checkout. The flag can be combined with a remote name: `git default --print-only upstream`.

### `checkout`

Reads the first line piped to it and runs `git checkout` with that value.

### `gh-pr-context`

Run `gh-pr-context 326` from the repository or pass a GitHub pull request URL. The command prints JSON with the PR base and head OIDs, the current target-branch OID, and GitHub's changed-file list. It requires `gh` and `jq` and stops if the PR has more than 100 files.

## Git Functions

### `gbr`

Pick a local branch, sorted by most recent commit. The preview shows its eight latest commits. Press Enter to switch branches or Esc to cancel.

### `gwcd`

From anywhere in a repository, search its worktrees by branch or path. Press Enter to change to the selected worktree's root directory or Esc to stay where you are. Detached worktrees appear with the label `detached`.

### First push

When a branch has no upstream, a plain `git push` asks before publishing it. Enter cancels. Answer `y` to push and set the upstream. Explicit commands such as `git push -u origin HEAD` bypass the prompt.

## Standalone Raycast script

The main setup skips custom commands. To install the existing UUID command separately, run `setup/macos/raycast-scripts.sh`.

### `UUID to BIN`

Accepts a UUID argument or reads one from the clipboard, converts it to 32 hexadecimal characters, and copies the result. The Raycast window dismisses after the command runs.
