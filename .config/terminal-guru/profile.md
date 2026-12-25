---
# YAML front matter: values are data, explanations are comments.
# Read a field: yq --front-matter=extract '.terminal_stack.terminal' profile.md
terminal_stack:
  shell: zsh                          # ZDOTDIR=~/.config/zsh (set in ~/.zshenv)
  shell_framework: zcomet
  # loaded by zcomet; conf.d/ is autoloaded
  shell_plugins: [mattmc3/zephyr, zsh-vi-mode, fzf-tab, autosuggestions, syntax-highlighting]
  prompt: starship
  terminal: rex                       # Rex.app 1.0.1; Ghostty.app + iTerm.app also in ~/Applications/Comm/Terminals
  terminal_env:
    TERM_PROGRAM: rex
    TERM: xterm-256color
    COLORTERM: truecolor
  multiplexer: rex                    # Rex sessions/windows/blocks; tmux 3.8a installed, no server running
  session_manager: rex                # sesh 2.39.0 still installed + Alt-s widget in conf.d/sesh.zsh (tmux-only, stale)
  env_manager: mise                   # direnv 2.38.2 is ALSO installed (not hooked in zshrc)
  version_manager: mise               # global tools: node 22 only; rbenv/asdf hooks in zsh config but binaries absent
  secret_store: secrets               # zsh function ~/.config/zsh/functions/secrets (keychain wrapper; confirm); secretive + gpg-suite casks
  package_managers: [homebrew, uv, npm, cargo, krew]
  dotfile_manager: yadm               # ~366 tracked files; see `dotfiles` below
  editor: nvim                        # see `editor` below
  history: "zsh native"               # HISTFILE=$ZDOTDIR/.zsh_history; atuin 18.29 installed but its zcomet load is commented out

dotfiles:
  manager: yadm
  repo: "~/.local/share/yadm/repo.git"
  bootstrap: "~/.config/yadm/bootstrap"
  hooks: [pre_commit, post_commit]

preferences:
  default_task_runner: mise           # just 1.60 also installed (justfiles.lua nvim plugin)
  function_location: "~/.config/zsh/functions"   # zephyr zfunctions autoload
  completion_location: "~/.config/zsh/completions"
  mise_task_style: included_files     # ~/.config/mise/mise.toml [task_config] includes dirs + talos.toml/unifi.toml
  credential_pattern: multi_tenant    # talos/unifi tasks use profile env (TALOS_NODE, UNIFI_HOST, ...)
  picker: fzf                         # fzf 0.76 primary; television 0.15.9 has tmux-centric cable channels; gum 2.0.2
  dotfile_commits: "cd ~ && yadm add <path>; never git in $HOME; yadm paths are cwd-relative"
  vault_access: "obsidian CLI"        # vault ~/Notes (obsidian.nvim workspace "notes")

# The user's Rex preferences; they override the default convention.
rex:
  layout:
    session: project                  # one session per project
    tabs: 1                           # one tab, where cooperating panes stay visible
    pane: workstream                  # one pane per agent or process
    pane_label: "role:topic"
  review_panes:
    viewer: mdd # prose markdown
    data_viewer: "nvim -R" # YAML, TOML, front-matter-heavy files: mdd shows nested values empty
    diff_viewer: "nvim -R -d <current> <proposed>" # a proposed change: side by side, never a .diff file
    label: "review:<file>"
    prefer_over_task: true # a doc reviewable now opens in a pane; a Your Review task only when it can wait

versions:
  mise: "2026.12.16"
  tmux: "3.8a"
  sesh: "2.39.0"
  zsh: "5.9"
  rex: "1.0.1"                        # from `rex whoami --json` (rex has no --version flag)
  nvim: "0.13.0"
  yadm: "3.5.0"
  fzf: "0.76.0"
  starship: "1.28.1"
  rtk: "1.4.0"
  mdd: "2.0.3"                        # brew formula mddog

editor:
  command: nvim                       # EDITOR=nvim
  distro: LazyVim
  lazyvim_json_version: 8             # lazyvim.json
  config: "~/.config/nvim"
  config_tracked_by: yadm
  config_tracked_files: 46
  lazyvim_extras: [ai.claudecode, coding.mini-surround, coding.yanky, dap.core, dap.nlua,
    editor.dial, editor.fzf, editor.harpoon2, editor.inc-rename, editor.navic,
    editor.refactoring, editor.snacks_picker, formatting.prettier, lang.ansible,
    lang.docker, lang.git, lang.go, lang.helm, lang.json, lang.markdown, lang.nix,
    lang.python, lang.rego, lang.terraform, lang.toml, lang.typescript, lang.yaml,
    ui.mini-animate, ui.treesitter-context, util.dot, util.project]
  mason_lsp: [ansible-language-server, bash-language-server, diagnostic-languageserver,
    docker-compose-language-service, dockerfile-language-server, golangci-lint-langserver,
    gopls, graphql-language-service-cli, helm-ls, json-lsp, lua-language-server,
    markdown-oxide, marksman, nil, pkl-lsp, pyright, regols, ruby-lsp, ruff,
    taplo, terraform-ls, typescript-language-server, vtsls, yaml-language-server]
  non_mason_lsp: ["sourcekit (xcrun)"]
  treesitter_parser_count: 47
  # "git*" and "go*" stand for the parser families
  treesitter_parsers: [bash, c, diff, dockerfile, fish, "git*", "go*", hcl, helm, html,
    javascript, jsdoc, json, json5, jsonc, just, lua, luadoc, luap, markdown,
    markdown_inline, ninja, nix, pkl, printf, python, query, regex, rego, rst, ruby,
    swift, terraform, toml, tsx, typescript, vim, vimdoc, xml, yaml]
  markdown:
    - "vellum.nvim (<leader>ms split preview)"
    - "render-markdown.nvim (<leader>mr/me/mc, LSP completions)"
    - "obsidian.nvim (~/Notes, telescope picker)"
    - "markdown-oxide + marksman LSP"
  editing_tools:
    - "inc-rename (<leader>cr)"
    - "grug-far (LazyVim <leader>sr)"
    - "rip-substitute (g/)"
    - "refactoring.nvim"
    - "LazyVim <leader>ca code actions"
  agent_support:
    - "lua/config/directory-watcher.lua (libuv fs_event -> checktime, reloads buffers changed by agents)"
    - "claudecode extra"
    - "pi.lua"
  nav: "smart-splits.nvim (tmux @pane-is-vim) + Rex init.lua vim_aware action (foreground-process check)"

multiplexer:
  rex_config:
    path: "~/.config/rex/init.lua"
    lines: 53
    note: "migrated from tmux.conf: ctrl+a prefix, vim-aware ctrl/alt+hjkl, copy mode"
    yadm_state: "modified, uncommitted"
  rex_sessions_live: 10               # rex ls
  tmux_leftover:
    path: "~/.config/tmux"
    tmux_conf_lines: 528
    plugins: "TPM + 12 plugins incl. resurrect/continuum/powerkit"
    yadm_tracked_files: 9
  sesh_leftover:
    config: "~/.config/sesh/sesh.toml"   # claude/ollama/lmstudio session recipes
    widget: "conf.d/sesh.zsh Alt-s"
  zellij:
    version: "0.46.2"
    note: "installed; init.lua says intentionally not migrated"

terminal_emulators:
  rex:
    primary: true                     # Rex.app
  ghostty:
    config: "~/.config/ghostty/config"   # yadm-tracked
    themes: "solarized dark/light"
    fonts: ["Anka/Coder", Menlo]
    quick_terminal: "ctrl+shift+1"
    cli_on_path: false
  iterm2:
    app_present: true
    config: "~/.config/zsh/.iterm2"
    shell_integration: "conf.d/~iterm2_shell_integration.zsh"   # disabled via ~ prefix

mise_global_tasks:                    # counts per group; `cd ~ && mise tasks ls`
  total: 32
  groups:
    cluster: 1                        # cluster:status
    k8s: 3                            # nodes, pods, upgrade
    openrig: 3                        # check, convert, new
    portcullis: 2
    talos: 6
    unifi: 17

workflow_patterns:
  dotfile_edit_commit:
    commands: ["vim <dotfile>", "yadm add <file>", "yadm commit"]
    frequency: 29                     # yadm in full history
    suggested_graduation: function
    status: observed
  claude_no_altscreen:
    commands: ["CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN=1 claude ..."]
    frequency: 13
    suggested_graduation: function    # alias/function or export in conf.d/claude.zsh
    status: suggested
  dns_probe:
    commands: ["dig <host>", "ping <host>"]
    frequency: 59
    suggested_graduation: function
    status: observed

tool_preferences:                     # full .zsh_history counts (first word)
  ls: { use_count: 89, alias: "l = ls -lhF" }
  zoxide: { use_count: 82, alias: "cd = z" }
  mise: { use_count: 52, preferred_for: ["infra tasks", "env/tools"] }
  bat: { use_count: 52, alias: "cat = bat" }
  brew: { use_count: 43 }
  nvim: { use_count: 38, alias: "vim = nvim" }
  openrig: { use_count: 31, alias: rig }
  yadm: { use_count: 29 }
  abctl: { use_count: 26 }
  claude: { use_count: 21 }
  ag: { use_count: 20, note: "silver searcher still used over rg in shell" }
  kubecolor: { use_count: 11, alias: "k = kubecolor" }
---

## Notes

From the terminal-guru survey of 2026-12-24 (read-only), made valid YAML the same day.
Stale and conflicting config found by the survey is tracked in OmniFocus
([Coordinate agents over Rex and give them neovim to edit with](omnifocus:///project/lOwn9rE1n_n), Cleanup group).
Metrics only; no secrets recorded. The `rex:` section is the user's preference and overrides
the default convention in terminal-guru's rex_composition.md.
