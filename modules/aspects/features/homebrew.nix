# Homebrew itself and the core and cask taps are lock-pinned; other taps are
# cloned by brew. Application updates are explicit.
{inputs, ...}: let
  brewVersion = "7.0.10";
in {
  den.aspects.features.homebrew.darwin = {
    config,
    lib,
    ...
  }: let
    cfg = config.nix-homebrew;
    shellEnvironment = prefix:
      lib.optionalString prefix.enable ''
        export HOMEBREW_PREFIX=${lib.escapeShellArg prefix.prefix}
        export HOMEBREW_CELLAR=${lib.escapeShellArg "${prefix.prefix}/Cellar"}
        export HOMEBREW_REPOSITORY=${lib.escapeShellArg "${prefix.library}/.homebrew-is-managed-by-nix"}
      '';
  in {
    imports = [inputs.nix-homebrew.darwinModules.nix-homebrew];
    nix-homebrew = {
      enable = true;
      package =
        inputs.brew-src
        // {
          name = "brew-${brewVersion}";
          version = brewVersion;
        };
      enableZshIntegration = false;
      user = config.system.primaryUser;
      mutableTaps = true;
      taps = {
        "homebrew/homebrew-core" = inputs.homebrew-core;
        "homebrew/homebrew-cask" = inputs.homebrew-cask;
      };
    };

    # nix-homebrew creates Taps as root, and immutable taps leave a store symlink
    # behind. `brew tap` needs a directory its user can write to.
    system.activationScripts.setup-homebrew.text = lib.mkIf cfg.mutableTaps (lib.mkBefore (
      lib.concatMapStrings (prefix: let
        taps = lib.escapeShellArg "${prefix.library}/Taps";
      in
        lib.optionalString prefix.enable ''
          if [[ -L ${taps} ]]; then
            rm ${taps}
          fi
          /usr/bin/install -d -o ${lib.escapeShellArg cfg.user} -g ${lib.escapeShellArg cfg.group} ${taps}
        '') (builtins.attrValues cfg.prefixes)
    ));

    # Equivalent to brew shellenv, without spawning brew for every new shell.
    # CPUTYPE is a zsh builtin; retain the Intel prefix for Rosetta shells.
    programs.zsh.interactiveShellInit = lib.mkIf cfg.enable ''
      case "$CPUTYPE" in
        arm64|aarch64)
          ${shellEnvironment cfg.prefixes.${cfg.defaultArm64Prefix}}
          ;;
        x86_64)
          ${shellEnvironment cfg.prefixes.${cfg.defaultIntelPrefix}}
          ;;
      esac
      typeset -U path fpath
      path=("$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin" "''${path[@]}")
      fpath=("$HOMEBREW_PREFIX/share/zsh/site-functions" "''${fpath[@]}")
      export PATH FPATH
      # An empty MANPATH component preserves the system's default man directories.
      [[ -z "''${MANPATH-}" ]] || export MANPATH=":''${MANPATH#:}"
      if [[ ":''${INFOPATH-}:" != *":$HOMEBREW_PREFIX/share/info:"* ]]; then
        export INFOPATH="$HOMEBREW_PREFIX/share/info:''${INFOPATH-}"
      fi
    '';

    homebrew = {
      enable = true;
      taps = builtins.attrNames config.nix-homebrew.taps;
      # The static zsh environment above owns initialization.
      enableZshIntegration = false;
      greedyCasks = true;
      caskArgs = {
        appdir = "/Applications";
      };
      global = {
        autoUpdate = false;
        brewfile = false;
      };
      onActivation = {
        # brew update cannot run against the pinned taps; rebuild refreshes clones.
        autoUpdate = false;
        upgrade = true;
        cleanup = "uninstall";
        extraEnv = {
          HOMEBREW_NO_ANALYTICS = "1";
          HOMEBREW_NO_ASK = "1";
        };
      };
    };
  };
}
