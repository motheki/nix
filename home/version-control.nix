# Git, Jujutsu, GitHub and SSH, with identity and SSH commit signing.
_: let
  email = "trevoropiyo@trevoropiyo.com";
  sshIdentity = "~/.ssh/trevoropiyo";
in {
  programs = {
    gh = {
      enable = true;
      settings = {
        git_protocol = "ssh";
        prompt = true;
        telemetry = "disabled";
      };
    };
    gh-dash.enable = true;

    git = {
      enable = true;
      maintenance.enable = true;
      lfs.enable = true;
      ignores = [
        "*.swp"
        ".astro/"
        ".devenv/"
        ".direnv/"
        ".DS_Store"
        ".env"
        ".npmrc"
        ".venv/"
        "dist/"
        "node_modules/"
      ];
      settings = {
        user = {
          name = "trevoropiyo";
          inherit email;
          signingkey = "${sshIdentity}.pub";
        };
        core.pager = "hunk pager";
        diff.tool = "hunk";
        difftool = {
          hunk.cmd = ''hunk difftool "$LOCAL" "$REMOTE" "$MERGED"'';
          prompt = false;
        };
        commit.gpgsign = true;
        format.signoff = true;
        gpg.format = "ssh";
        init.defaultBranch = "main";
        merge.conflictStyle = "zdiff3";
        pull.rebase = true;
        push.autoSetupRemote = true;
        tag.gpgsign = true;
      };
    };

    git-cliff = {
      enable = true;
      settings = {
        header = "Change Log";
        trim = true;
      };
    };

    jujutsu = {
      enable = true;
      settings = {
        user = {
          name = "Trevor Opiyo";
          inherit email;
        };
        ui = {
          pager = ["hunk" "pager"];
          diff-formatter = ":git";
          editor = "nvim";
          default-command = "log";
        };
        signing = {
          behavior = "drop";
          backend = "ssh";
          key = "${sshIdentity}.pub";
          backends.ssh.allowed-signers = "~/.ssh/allowed_signers";
        };
        remotes.origin.auto-track-bookmarks = "*";
        fsmonitor = {
          backend = "watchman";
          watchman.register-snapshot-trigger = true;
        };
        snapshot.auto-update-stale = true;
        git = {
          colocate = true;
          track-default-bookmark-on-clone = true;
          abandon-unreachable-commits = true;
          fetch = "origin";
          push = "origin";
        };
        revsets.git-sign-on-push = "~signed() & mine()";
      };
    };
    jjui.enable = true;

    ssh = {
      enable = true;
      enableDefaultConfig = false;
      # The system (Apple) client: it reads key passphrases from the Keychain.
      settings."*" = {
        AddKeysToAgent = "yes";
        UseKeychain = "yes";
        IdentityFile = sshIdentity;
      };
    };
  };

  # SSH commit signing only works once the key is in macOS's launchd-managed
  # ssh-agent, so load it at login from the passphrase stored once with
  # `/usr/bin/ssh-add --apple-use-keychain ~/.ssh/trevoropiyo`.
  launchd.agents.ssh-add = {
    enable = true;
    config = {
      ProgramArguments = ["/usr/bin/ssh-add" "--apple-load-keychain"];
      RunAtLoad = true;
      ProcessType = "Background";
    };
  };
}
