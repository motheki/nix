# The user. Home Manager runs as a nix-darwin submodule (see ../darwin).
{config, ...}: let
  home = config.home.homeDirectory;
  androidHome = "${home}/Library/Android/sdk";
in {
  imports = [
    ./command-line.nix
    ./editor.nix
    ./media.nix
    ./shell.nix
    ./version-control.nix
  ];

  home = {
    stateVersion = "27.05";
    enableNixpkgsReleaseCheck = false;
    sessionVariables.ANDROID_HOME = androidHome;
    sessionPath = [
      # nix-homebrew's shell integration only reaches interactive shells;
      # scripts and agents need the Homebrew-installed tools too.
      "/opt/homebrew/bin"
      "/opt/homebrew/sbin"
      "${androidHome}/emulator"
      "${androidHome}/platform-tools"
      "${home}/.local/bin"
      "${home}/.npm/bin"
      "${home}/.bun/bin"
      "${home}/.cargo/bin"
      "${home}/go/bin"
    ];
  };

  targets.darwin.copyApps = {
    enable = true;
    directory = "Applications/home-manager";
  };
}
