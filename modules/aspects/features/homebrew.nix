# Homebrew itself and every tap are lock-pinned flake inputs; `brew tap` is
# unavailable. Application updates are explicit.
{inputs, config, ...}: let
  brewVersion = "7.0.10";
in {
  den.aspects.features.homebrew.darwin = {
    imports = [inputs.nix-homebrew.darwinModules.nix-homebrew];
    nix-homebrew = {
      enable = true;
      package =
        inputs.brew-src {
          name = "brew-${brewVersion}";
          version = brewVersion;
        };
      user = config.system.primaryUser;
      mutableTaps = false;
      taps = {
        "homebrew/homebrew-core" = inputs.homebrew-core;
        "homebrew/homebrew-cask" = inputs.homebrew-cask;
        "anomalyco/homebrew-tap" = inputs.homebrew-anomalyco;
        "dmtrkovalenko/homebrew-fff" = inputs.homebrew-fff;
        "olliejudge/homebrew-tap" = inputs.homebrew-olliejudge;
        "oven-sh/homebrew-bun" = inputs.homebrew-bun;
      };
    };

    homebrew = {
      enable = true;
      taps = builtins.attrNames config.nix-homebrew.taps;
      greedyCasks = true;
      caskArgs = {
        appdir = "/Applications";
      };
      global = {
        autoUpdate = true;
        brewfile = false;
      };
      onActivation = {
        autoUpdate = true;
        upgrade = true;
        cleanup = "zap";
        extraEnv = {
          HOMEBREW_NO_ANALYTICS = "1";
          HOMEBREW_NO_ASK = "1";
        };
      };
    };
  };
}
