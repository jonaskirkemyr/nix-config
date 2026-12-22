{ config, pkgs, lib, username, ... }:

{
  home.username = username;
  home.homeDirectory = "/home/${username}";
  # Do not bump this casually — it selects migration behaviour, not a version.
  home.stateVersion = "24.05";

  # Makes Home Manager behave properly on a non-NixOS distro. Replaces the
  # hand-written XDG_DATA_DIRS: it puts the Nix profile's share/ ahead of
  # /usr/share so Nix-installed .desktop files show up in the KDE launcher,
  # sources nix.sh, fixes XCURSOR_PATH, and adds /usr/share/zsh/site-functions
  # to fpath so the image's zsh completions still work.
  targets.genericLinux.enable = true;

  # genericLinux turns this on by default and then nags at every switch to run
  # `sudo non-nixos-gpu-setup`. That script links Nix-built GL/Vulkan drivers for
  # Nix-built GUI apps. The only one is IntelliJ, which draws with Java2D rather
  # than OpenGL; every other GUI app comes from the OS image or Flatpak and uses
  # the system drivers.
  targets.genericLinux.gpu.enable = false;

  home.sessionVariables = {
    DIRENV_LOG_FORMAT = ""; # Empty string disables logs
  };

  programs.git = {
    enable = true;

    lfs.enable = true; # replaces git-lfs in home.packages

    # Nothing identifying is in this repo, so it's reusable as-is by anyone.
    # Name, email, signing key and whether to sign all live in an untracked
    # per-machine file. On my BlueBuild image, `ujust set-git-identity` writes
    # it from a GitHub username; otherwise see the README.
    #
    # Home Manager emits `includes` with mkAfter, so this lands at the end of
    # ~/.config/git/config and wins over anything set above. Git silently
    # ignores the include when the file is missing, so a machine without it just
    # gets git's usual "please tell me who you are" on the first commit.
    includes = [ { path = "~/.config/git/identity"; } ];

    # `settings` replaces `extraConfig` and `aliases`, both deprecated in 25.11
    # (they still work, but warn on every switch).
    settings = {
      init.defaultBranch = "main";
      pull.rebase = true;

      alias = {
        co = "checkout";
        cob = "checkout -b";
        undo = "reset HEAD~1 --mixed";
        br = "branch --format='%(HEAD) %(color:yellow)%(refname:short)%(color:reset) - %(contents:subject) %(color:green)(%(committerdate:relative))' --sort=-committerdate";
        lg = "!git log --pretty=format:\"%C(magenta)%h%Creset -%C(red)%d%Creset %s %C(dim green)(%cr) [%an]\" --abbrev-commit -30";
        adog = "!git log --all --decorate --oneline --graph";
      };
    };
  };

  # GitHub CLI. Git traffic stays on SSH (the existing key); gh itself still needs
  # an API token from a one-time `gh auth login` per machine, since the GitHub API
  # doesn't accept SSH keys. The token lives in ~/.config/gh/hosts.yml (or the
  # keyring), never in this repo. No credential helper: git never uses HTTPS here.
  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = false;
    settings.git_protocol = "ssh";
  };

  # gpg-agent forgets the passphrase 10 minutes after the last use (2 hours at most) by default,
  # so long unattended jobs that sign commits hit a pinentry nobody answers. Keep it for a
  # working day: unlock once in the morning.
  home.file.".gnupg/gpg-agent.conf".text = ''
    pinentry-program ${pkgs.pinentry-qt}/bin/pinentry-qt
    default-cache-ttl 28800
    max-cache-ttl 28800
  '';

  # vim-full (below, in home.packages) is already compiled with +clipboard,
  # but without a vimrc present it auto-sources $VIMRUNTIME/defaults.vim
  # instead, which sets mouse=a but leaves yank/delete in vim's own register.
  # unnamedplus routes those through the system clipboard too.
  home.file.".vimrc".text = ''
    set mouse=a
    set clipboard=unnamedplus
  '';

  programs.kitty = {
    enable = true;
    # The kitty binary comes from the OS image (Fedora RPM) so it can use the
    # system GL drivers directly. Home Manager writes kitty.conf only.
    package = null;

    font.name = "Inconsolata Nerd Font Propo";
    font.size = 11;

    settings = {
      scrollback_lines = 10000;
      enable_audio_bell = false;

      background_opacity = 0.85;
      # background_blur=1;

      copy_on_select = "yes";

      #dracula https://github.com/dracula/kitty/blob/master/dracula.conf
      background = "#282a36";
      foreground = "#f8f8f2";
      cursor = "#f8f8f2";
      cursor_text_color = "background";
      selection_background = "#44475a";
      selection_foreground = "#ffffff";
      url_color = "#8be9fd";

      # black
      color0 = "#21222c";
      color8 = "#6272a4";
      # red
      color1 = "#ff5555";
      color9 = "#ff6e6e";
      # green
      color2 = "#50fa7b";
      color10 = "#69ff94";
      # yellow
      color3 = "#f1fa8c";
      color11 = "#ffffa5";
      # blue
      color4 = "#bd93f9";
      color12 = "#d6acff";
      # magenta
      color5 = "#ff79c6";
      color13 = "#ff92df";
      # cyan
      color6 = "#8be9fd";
      color14 = "#a4ffff";
      # white
      color7 = "#f8f8f2";
      color15 = "#ffffff";

      tab_bar_style = "powerline";
      tab_title_template = "{title.split('/')[-1]}";

      # Tab bar colors
      active_tab_foreground = "#282a36";
      active_tab_background = "#f8f8f2";
      inactive_tab_foreground = "#282a36";
      inactive_tab_background = "#6272a4";

      # Marks
      mark1_foreground = "#282a36";
      mark1_background = "#ff5555";

      # Splits/Windows
      active_border_color = "#f8f8f2";
      inactive_border_color = "#6272a4";
    };

    keybindings = {
      "ctrl+v" = "paste_from_clipboard";
      "ctrl+t" = "new_tab";
      "ctrl+w" = "close_tab";
      "ctrl+shift+left" = "previous_tab";
      "ctrl+shift+right" = "next_tab";

      "ctrl+1" = "goto_tab 1";
      "ctrl+2" = "goto_tab 2";
      "ctrl+3" = "goto_tab 3";
      "ctrl+4" = "goto_tab 4";

      "ctrl+alt+1" = "first_window";
      "ctrl+alt+2" = "second_window";
      "ctrl+alt+3" = "third_window";
      "ctrl+alt+4" = "fourth_window";

      "ctrl+alt+e" = "next_window";
      "ctrl+alt+q" = "previous_window";
      "ctrl+alt+w" = "close_window";
      "ctrl+alt+r" = "start_resizing_window";
      "ctrl+alt+enter" = "launch --cwd=current";
      "ctrl+alt+l" = "next_layout";
    };
  };

  programs.home-manager.enable = true;

  # Clones intellij-config where the zsh `idea` function below expects it. Only
  # when missing, so it never touches a checkout you have local changes in, and an
  # offline switch just warns. The image's /usr/bin/git, not pkgs.git: it already
  # trusts the system CA store, which a Nix-built git on Fedora does not reliably find.
  home.activation.cloneIntellijConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    dir="$HOME/git/jonask/intellij-config"
    if [[ ! -d "$dir/.git" ]]; then
      run mkdir -p "$HOME/git/jonask"
      run /usr/bin/git clone https://github.com/jonaskirkemyr/intellij-config.git "$dir" \
        || warnEcho "could not clone intellij-config; skipped"
    fi
  '';

  # Only things the OS image does NOT provide. Anything graphical, and anything
  # Fedora packages well, belongs in the image instead — see the README.
  home.packages = with pkgs; [
    # The exception to "graphical belongs in the image": as a Flatpak it could not
    # see the nix dev shells, direnv or the JDKs they provide.
    intellij-idea # formerly jetbrains.idea, renamed upstream
    claude-code
    vim-full
    gnupg
    pinentry-tty
    lazygit # not in Fedora's repos
    bitwarden-cli # `bw`. The desktop app is a Flatpak in the image
    ripgrep # rg
    fd
    jq
    btop
  ];

  # Ctrl-R fuzzy history, Ctrl-T fuzzy file picker, Alt-C fuzzy cd. fd makes the
  # file picker respect .gitignore
  programs.fzf = {
    enable = true;
    defaultCommand = "fd --type f --hidden --exclude .git";
    fileWidget.command = "fd --type f --hidden --exclude .git";
  };

  # `z <part of a path>` jumps to the best match among directories you've been
  # to. Replaces oh-my-zsh's `z` plugin, which defines the same command
  programs.zoxide.enable = true;

  programs.bat.enable = true;

  # Integration off: it would alias `ls` itself, and redefine `ll` below
  programs.eza = {
    enable = true;
    enableZshIntegration = false;
  };

  # Weekly: deletes Home Manager generations older than 30 days, then collects
  # the store. The store is /var/lib/nix, the same partition as the OS images,
  # so this is what keeps /var from filling up. Runs as a user timer
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true; # caches dev shells; makes `use flake` fast
    config = {
      log_format = "";
    };
  };

  xdg.enable = true;
  # The nixGL-wrapped kitty desktop entry is gone: the RPM ships its own.

  programs.zsh = {
    enable = true;

    # Keep ~/.zshrc where it is. Home Manager will move the default to
    # ~/.config/zsh, and the image's login shell setup expects the old place.
    dotDir = config.home.homeDirectory;

    # Note: Home Manager's zsh module writes the config but does NOT install
    # zsh. The binary comes from the image, which is also what /etc/passwd
    # points at (`sudo usermod -s /usr/bin/zsh $USER`).

    # Enable starship prompt
    autosuggestion.enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      plugins = [ "npm" "nvm" ]; # no "z": zoxide replaces it
      theme = "robbyrussell";
    };

    shellAliases = {
      ll = "eza -lah --git --group-directories-first";
    };

    # No direnv hook here: programs.direnv.enableZshIntegration (on by default)
    # already emits `eval "$(direnv hook zsh)"`. Doing it twice hooks twice.
    initContent = ''
      # Set environment variables
      export EDITOR=vi
      export PATH="$HOME/.local/bin:$PATH"
      export GPG_TTY=$(tty)

      # `idea .` starts IntelliJ detached from the terminal. The function lives in
      # the intellij-config repo; machines that haven't cloned it just skip this.
      if [[ -r ~/git/jonask/intellij-config/shell/idea.zsh ]]; then
        source ~/git/jonask/intellij-config/shell/idea.zsh
      fi
    '';
  };

  # Starship prompt
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      add_newline = true;
      format = "$username$hostname$directory$git_branch$git_state$git_status$nodejs$cmd_duration$line_break$character";

      directory = {
        style = "bold blue";
        truncation_length = 3;
      };

      character = {
        success_symbol = "[❯](purple)";
        error_symbol = "[❯](red)";
        vimcmd_symbol = "[❮](green)";
      };

      nodejs = {
        symbol = "";
        format = "[ $symbol ($version) ]($style)";
      };
    };
  };
}
