# Shared server configuration, with each client's native integration.
{
  den.aspects.features.agent-search.homeManager = {
    config,
    lib,
    pkgs,
    ...
  }: let
    fff = import ../../_lib/fff.nix {inherit lib pkgs;};
  in {
    home.packages = [pkgs.fff-mcp];
    programs = {
      mcp = {
        enable = true;
        servers.fff = fff.server;
      };
      codex = {
        enable = true;
        # Homebrew supplies Codex; preserve app-managed settings and logins.
        package = null;
        mutableSettings = true;
        enableMcpIntegration = true;
        inherit (fff) context;
        # HM treats a per-client server override as a whole identity.
        settings.mcp_servers.fff =
          fff.server
          // {
            # Codex rewrites its config. A copied store path can outlive its
            # generation and be garbage-collected; follow the active profile.
            command = "${config.home.profileDirectory}/bin/fff-mcp";
            enabled_tools = fff.tools;
            tools = lib.genAttrs fff.tools (_: {approval_mode = "approve";});
          };
      };
    };
  };
}
