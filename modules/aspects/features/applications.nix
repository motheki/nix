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
        "helium-browser"
        "linear"
        "t3-code@nightly"
        "codex"
      ];
      brews = [
        "fx-agent"
        "hunk"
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
