# nix-homebrew installs Homebrew and its taps from flake.lock; nix-darwin then
# installs exactly the formulae and casks listed here on every switch.
# `nix flake update` is what moves Homebrew, a tap or a package version.
{
  inputs,
  config,
  ...
}: {
  imports = [inputs.nix-homebrew.darwinModules.nix-homebrew];

  nix-homebrew = {
    enable = true;
    # Also keep the Intel prefix (/usr/local) for Rosetta.
    enableRosetta = true;
    user = config.system.primaryUser;
    # Taps come only from the inputs below; `brew tap` and `brew update` are off.
    mutableTaps = false;
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
      "dmtrkovalenko/homebrew-fff" = inputs.homebrew-fff;
      "olliejudge/homebrew-tap" = inputs.homebrew-olliejudge;
      "oven-sh/homebrew-bun" = inputs.homebrew-bun;
    };
    extraEnv = {
      HOMEBREW_NO_ANALYTICS = "1";
      HOMEBREW_NO_ASK = "1";
    };
  };

  homebrew = {
    enable = true;
    taps = builtins.attrNames config.nix-homebrew.taps;
    onActivation = {
      upgrade = true;
      # Anything not listed below is uninstalled.
      cleanup = "zap";
    };
    greedyCasks = true;
    caskArgs.appdir = "/Applications";

    # A formula from a third-party tap is written `user/tap/formula`, which
    # also grants it the trust Homebrew requires outside the official taps.
    brews = [
      "awscli"
      "bgrep"
      "chafa"
      "cocoapods"
      "dmtrkovalenko/fff/fff-mcp"
      "docker"
      "fastlane"
      "httpie"
      "hunk"
      "inetutils"
      "mdfried"
      "mole"
      "mosh"
      "node@24"
      "olliejudge/tap/dsmactools"
      "opencode"
      "openjdk@21"
      "oven-sh/bun/bun"
      "rm-improved"
      "rust"
      "rust-analyzer"
      "sd"
      "tailscale"
      "uv"
      "watchman"
      "yarn"
      "zig"
      "zls"
    ];
    casks = [
      "android-commandlinetools"
      "android-studio"
      "anomaly-hex"
      "ardia"
      "claude"
      "claude-code@latest"
      "discord@canary"
      "expo-orbit"
      "iina"
      "linear"
      "opencode-desktop"
      "orbstack"
      "paper-design"
      "steam"
      "t3-code@nightly"
      "utm@beta"
      "vorssaint"
    ];
  };
}
