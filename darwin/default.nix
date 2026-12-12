# The machine. nix-darwin owns the system, Homebrew (./homebrew.nix) and the
# Home Manager user (../home).
{
  inputs,
  lib,
  pkgs,
  ...
}: let
  user = "motheki";
in {
  imports = [
    inputs.home-manager.darwinModules.home-manager
    ./homebrew.nix
  ];

  networking.hostName = "mothekis-macbook-pro";
  nixpkgs = {
    hostPlatform = "aarch64-darwin";
    config.allowUnfree = true;
  };

  system = {
    stateVersion = 7;
    primaryUser = user;
    tools.darwin-uninstaller.enable = true;
  };
  users.users.${user}.home = "/Users/${user}";
  security.pam.services.sudo_local.touchIdAuth = true;

  # Home Manager owns zsh completion and the prompt.
  programs.zsh = {
    enableGlobalCompInit = false;
    promptInit = "";
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    # An existing backup stops activation instead of being overwritten.
    backupFileExtension = "before-declarative";
    overwriteBackup = false;
    extraSpecialArgs = {inherit inputs;};
    users.${user} = ../home;
  };

  nix = {
    # nix-darwin defaults to nixVersions.stable, which can lag upstream releases.
    package = pkgs.nixVersions.latest;
    # Flake-only: drop nix-darwin's legacy root-channel entry.
    nixPath = lib.mkForce ["nixpkgs=flake:nixpkgs"];
    settings = {
      # auto-allocate-uids is needed by this installation's dynamic build users.
      experimental-features = ["nix-command" "flakes" "auto-allocate-uids"];
      always-allow-substitutes = true;
      auto-optimise-store = false;
      # The user already has sudo, and Nix trust is root-equivalent.
      extra-trusted-users = [user];
      extra-substituters = [
        "https://cache.numtide.com"
        "https://nix-community.cachix.org"
        "https://devenv.cachix.org"
      ];
      extra-trusted-public-keys = [
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
      ];
    };
  };
}
