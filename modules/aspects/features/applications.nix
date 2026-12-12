{ ...}: {
  den.aspects.features.applications = {
    darwin.homebrew = {
      casks = [
        "steam"
        "vorssaint"
        "iina"
        "opencode-desktop"
        "orbstack"
        "utm@beta"
        "anomaly-hex"
        "discord@canary"
        "expo-orbit"
        "linear"
        "paper-design"
        "ardia"
        "t3-code@nightly"
        "claude"
        "claude-code@latest"
        "android-commandlinetools"
        "android-studio"
      ];
      brews = [
        "hunk"
        "tailscale"
        "chafa"
        "bgrep"
        "mole"
        "opencode"
        "httpie"
        "inetutils"
        "mosh"
        "mdfried"
        "rm-improved"
        "sd"
        "awscli"
        "dmtrKovalenko/fff/fff-mcp"
        "oven-sh/bun/bun"
        "olliejudge/tap/dsmactools"
        "cocoapods"
        "docker"
        "bgrep"
        "fastlane"
        "node@24"
        "openjdk@21"
        "rust"
        "rust-analyzer"
        "uv"
        "watchman"
        "yarn"
        "zig"
        "zls"
      ];
    };
    homeManager = {config, ...}: let
      homeDirectory = config.home.homeDirectory;
      androidHome = "${homeDirectory}/Library/Android/sdk";
    in {
      targets.darwin.copyApps = {
        enable = true;
        directory = "Applications/home-manager";
      };
      home = {
        sessionVariables = {
          ANDROID_HOME = androidHome;
        };
        sessionPath = [
          "/opt/homebrew/bin"
          "/opt/homebrew/sbin"
          "${androidHome}/emulator"
          "${androidHome}/platform-tools"
          "${homeDirectory}/.local/bin"
          "${homeDirectory}/.npm/bin"
          "${homeDirectory}/.bun/bin"
          "${homeDirectory}/.cargo/bin"
          "${homeDirectory}/go/bin"
        ];
      };
    };
  };
}
