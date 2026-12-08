# Shared identity and signing configuration; host-qualified aspects pick workloads.
{den, ...}: {
  den.aspects.motheki = {
    includes = [
      (den.batteries.user-shell "zsh")
    ];
    homeManager = {
      lib,
      pkgs,
      ...
    }: let
      email = "trevoropiyo@trevoropiyo.com";
      sshIdentity = "~/.ssh/trevoropiyo";
    in {
      programs = {
        git.settings.user = {
          name = "trevoropiyo";
          inherit email;
          signingkey = "${sshIdentity}.pub";
        };
        jujutsu.settings = {
          user = {
            name = "Trevor Opiyo";
            inherit email;
          };
          signing = {
            key = "${sshIdentity}.pub";
            backends.ssh.allowed-signers = "~/.ssh/allowed_signers";
          };
        };
        ssh.settings."*".IdentityFile = sshIdentity;
      };

      # Every process in the login session, shells, Dock apps and launchd jobs
      # alike, inherits the SSH_AUTH_SOCK of macOS's launchd-managed ssh-agent.
      # Apple's ssh adds the key there on first connection (UseKeychain), but
      # SSH commit signing only works once it is loaded, so load it at login
      # from the passphrase stored once with
      # `/usr/bin/ssh-add --apple-use-keychain ~/.ssh/trevoropiyo`.
      launchd.agents.ssh-add = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        enable = true;
        config = {
          ProgramArguments = ["/usr/bin/ssh-add" "--apple-load-keychain"];
          RunAtLoad = true;
          ProcessType = "Background";
        };
      };
    };
  };
}
