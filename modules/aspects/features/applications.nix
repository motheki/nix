# Desktop software and development toolchains have exactly one owner: Nix
# packages or Homebrew. Home Manager owns their session configuration.
{inputs, ...}: {
  den.aspects.features.applications = {
    # Third-party taps are lock-pinned flake inputs. Keys are the lowercase
    # `user/homebrew-repo` directory brew looks up under Library/Taps.
    darwin.nix-homebrew.taps = {
      "anomalyco/homebrew-tap" = inputs.homebrew-anomalyco;
      "dmtrkovalenko/homebrew-fff" = inputs.homebrew-fff;
      "olliejudge/homebrew-tap" = inputs.homebrew-olliejudge;
      "oven-sh/homebrew-bun" = inputs.homebrew-bun;
    };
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
        "dua-cli"
        "httpie"
        "inetutils"
        "mosh"
        "mdfried"
        "jless"
        "rm-improved"
        "sd"
        "awscli"
        "dmtrKovalenko/fff/fff-mcp"
        "oven-sh/bun/bun"
        "olliejudge/tap/dsmactools"
        "cocoapods"
        "docker"
        "fastlane"
        "go"
        "gopls"
        "node@24"
        "openjdk@21"
        "pnpm"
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
      pnpmHome = "${homeDirectory}/Library/pnpm";
    in {
      targets.darwin.copyApps = {
        enable = true;
        directory = "Applications/home-manager";
      };
      home = {
        sessionVariables = {
          ANDROID_HOME = androidHome;
          JAVA_HOME = "/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home";
          PNPM_HOME = pnpmHome;
        };
        sessionPath = [
          "/opt/homebrew/opt/node@24/bin"
          "/opt/homebrew/opt/openjdk@21/bin"
          "/opt/homebrew/bin"
          "/opt/homebrew/sbin"
          "${androidHome}/emulator"
          "${androidHome}/platform-tools"
          "${homeDirectory}/.local/bin"
          "${homeDirectory}/.npm/bin"
          "${pnpmHome}/bin"
          pnpmHome
          "${homeDirectory}/.yarn/bin"
          "${homeDirectory}/.bun/bin"
          "${homeDirectory}/.cargo/bin"
          "${homeDirectory}/go/bin"
        ];
      };
      # One activation mechanism for flake-based and standalone projects.
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
        config.global.hide_env_diff = true;
      };
      # Keep the CLI available without competing directory-change hooks.
      programs.devenv = {
        enable = true;
      };
    };
  };
}
