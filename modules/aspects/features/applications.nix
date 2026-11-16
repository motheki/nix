# Desktop software has exactly one owner: Nix packages or Homebrew casks.
{
  den.aspects.features.applications = {
    darwin.homebrew = {
      casks = [
        "steam"
        "vorssaint"
        "chatgpt"
        "macparakeet"
        "iina"
        "orbstack"
        "discord@canary"
        "zen"
        "expo-orbit"
        "paper-design"
        "google-chrome@canary"
        "linear"
        "t3-code@nightly"
        "codex"
        "claude"
        "webtorrent"
        "claude-code@latest"
      ];
      brews = [
        "fx-agent"
        "hunk"
        "tailscale"
        "chafa"
        "mole"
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
