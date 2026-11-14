# Interactive shell, prompt, completion, and session environment. Zsh is the
# login shell; the other shells remain available for explicit use.
_: {
  den.aspects.features.shell = {
    darwin.programs.zsh = {
      enableGlobalCompInit = false;
      promptInit = "";
    };
    homeManager = {lib, ...}: let
      # Restore Rex's server-matched CLI after Darwin/Homebrew PATH setup.
      # Keep this runtime-only: an unset REX_BIN_DIR must not enter sessionPath.
      rexPathInit = ''
        if [ -n "''${REX_BIN_DIR:-}" ]; then
          export PATH="$REX_BIN_DIR:$PATH"
        fi
      '';
    in {
      programs = {
        carapace.enable = true;
        starship.enable = true;
        zoxide.enable = true;

        # Direnv owns project activation. Keep mise available for explicit use
        # without a second runtime-selection prompt hook.
        mise = {
          enable = true;
          enableZshIntegration = false;
          enableBashIntegration = false;
          enableFishIntegration = false;
          enableNushellIntegration = false;
        };

        bash = {
          enable = true;
          enableVteIntegration = false;
          initExtra = lib.mkAfter rexPathInit;
        };
        zsh = {
          enable = true;
          initContent = lib.mkAfter rexPathInit;
          defaultKeymap = "viins";
          enableCompletion = true;
          # Apple and Nix zsh must not invalidate each other's completion dump.
          # Keep compinit's normal permission checks and cache invalidation.
          completionInit = ''
            autoload -Uz compinit && compinit -d "''${ZDOTDIR:-$HOME}/.zcompdump-$ZSH_VERSION"
          '';
          autocd = true;
          autosuggestion.enable = true;
          fastSyntaxHighlighting.enable = true;
          history = {
            ignoreAllDups = true;
            expireDuplicatesFirst = true;
            saveNoDups = true;
            findNoDups = true;
          };
        };
        fish = {
          enable = true;
          generateCompletions = true;
          interactiveShellInit = lib.mkAfter ''
            set -g fish_greeting
            if set -q REX_BIN_DIR; and test -n "$REX_BIN_DIR"
              fish_add_path --path --prepend --move "$REX_BIN_DIR"
            end
          '';
        };
        nushell = {
          enable = true;
          extraConfig = lib.mkAfter ''
            if ($env.REX_BIN_DIR? | default "" | is-not-empty) {
              $env.PATH = ($env.PATH | prepend $env.REX_BIN_DIR | uniq)
            }
          '';
          #plugins = with pkgs; [
          #  nushellPlugins.query
          #  nushellPlugins.skim
          #  nushellPlugins.polars
          #  nushellPlugins.gstat
          #];
          settings = {
            show_banner = false;
            edit_mode = "vi";
          };
        };

        nix-your-shell = {
          enable = true;
          nix-output-monitor.enable = true;
        };
        nix-search-tv = {
          enable = true;
          enableTelevisionIntegration = true;
        };
      };
    };
  };
}
