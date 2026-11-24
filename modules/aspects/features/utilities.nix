# General utilities without dedicated Home Manager modules.
{
  den.aspects.features.utilities.homeManager = {pkgs, ...}: {
    home.packages = with pkgs; [
      act3
      trash-cli
      dogedns
      duf
      gftp
      comma
      xcp
      grip-grab
      nix-diff
      nix-melt
      nix-tree
      vulnix
      yq-go
    ];
  };
}
