# Desktop software has exactly one owner: Nix packages or Homebrew casks.
{
  den.aspects.features.applications = {
    darwin.homebrew = {
      casks = [
        "steam"
        "vorssaint"
        "macparakeet"
        "iina"
        "opencode-desktop"
        "orbstack"
        "discord@canary"
        "expo-orbit"
        "linear"
        "paper-design"
        "ardia"
        "t3-code@nightly"
        "claude"
        "webtorrent"
        "claude-code@latest"
      ];
      brews = [
        "hunk"
        "tailscale"
        "chafa"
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
      ];
    };
    homeManager = _: {
      targets.darwin.copyApps = {
        enable = true;
        directory = "Applications/home-manager";
      };
    };
  };
}
