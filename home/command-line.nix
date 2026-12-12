# General-purpose terminal programs.
{
  inputs,
  config,
  pkgs,
  ...
}: {
  imports = [inputs.nix-index-database.homeModules.nix-index];

  home = {
    packages = with pkgs; [
      act3
      dogedns
      duf
      gftp
      grip-grab
      nerd-fonts.commit-mono
      nix-diff
      nix-melt
      nix-tree
      trash-cli
      vulnix
      xcp
      yq-go
    ];
    shellAliases.rebuild = "nh darwin switch --update";
  };

  fonts.fontconfig.enable = true;
  services.pueue.enable = true;

  programs = {
    aria2.enable = true;
    bottom.enable = true;
    fastfetch.enable = true;
    fd.enable = true;
    fzf.enable = true;
    jq.enable = true;
    lazydocker.enable = true;
    nix-index.enable = true;
    nix-index-database.comma.enable = true;
    ripgrep.enable = true;
    ripgrep-all.enable = true;
    television.enable = true;
    tiny.enable = true;

    bat = {
      enable = true;
      config.theme = "ansi";
      extraPackages = with pkgs.bat-extras; [
        batdiff
        batman
        batgrep
        batwatch
        prettybat
      ];
    };

    eza = {
      enable = true;
      extraOptions = [
        "--icons"
        "--all"
        "--long"
      ];
    };

    man = {
      enable = true;
      package = pkgs.man;
    };

    nh = {
      enable = true;
      clean.enable = true;
      darwinFlake = "${config.home.homeDirectory}/Repos/personal/nix";
    };

    skim = {
      enable = true;
    };

    tealdeer = {
      enable = true;
      settings.updates.auto_update = true;
    };
  };
}
