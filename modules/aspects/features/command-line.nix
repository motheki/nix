# General-purpose terminal programs. Development toolchains live with the
# applications; interactive shell behavior is kept in its own profile.
{inputs, ...}: {
  den.aspects.features.command-line.homeManager = {pkgs, ...}: {
    # A weekly prebuilt nix-index database, so `nix-locate`, the
    # command-not-found hook and comma never index nixpkgs locally.
    imports = [inputs.nix-index-database.homeModules.nix-index];

    fonts.fontconfig.enable = true;
    services.pueue.enable = true;

    programs = {
      aria2.enable = true;
      fastfetch.enable = true;
      fd.enable = true;
      jq.enable = true;
      bottom.enable = true;
      lazydocker.enable = true;
      fzf.enable = true;
      ripgrep.enable = true;
      ripgrep-all.enable = true;
      tealdeer = {
        enable = true;
        settings.updates.auto_update = true;
      };
      television = {
        enable = true;
      };
      nix-index.enable = true;
      nix-index-database.comma.enable = true;
      skim = {
        enable = true;
        enableZshIntegration = false;
      };
      tiny.enable = true;

      nh = {
        enable = true;
        clean = {
          enable = true;
        };
      };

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
    };
  };
}
