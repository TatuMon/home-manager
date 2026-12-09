{
  agentic-nix,
  config,
  pkgs,
  ...
}:
let
  mcpDir = "${config.home.homeDirectory}/.config/mcp";
in
{
  imports = [ agentic-nix.homeModules.agentic ];
  agentic.enable = true;

  age.secrets = {
    "mcp/giteahost" = {
      file = ./../secrets/mcpgiteahost.age;
      path = "${mcpDir}/.mcpgiteahost";
    };
    "mcp/giteatoken" = {
      file = ./../secrets/mcpgiteatoken.age;
      path = "${mcpDir}/.mcpgiteatoken";
    };
    "mcp/paiansdevpat" = {
      file = ./../secrets/mcppaiansdevpat.age;
      path = "${mcpDir}/.mcppaiansdevpat";
    };
  };

  home.packages = with pkgs; [
    gitea-mcp-server
    github-mcp-server
  ];

  programs.mcp.servers = {
    gitea = {
      type = "local";
      command = "${pkgs.gitea-mcp-server}/bin/gitea-mcp";
      args = [
        "-t"
        "stdio"
      ];
      env = {
        GITEA_HOST.file = config.age.secrets."mcp/giteahost".path;
        GITEA_ACCESS_TOKEN.file = config.age.secrets."mcp/giteatoken".path;
      };
    };
    github = {
      type = "local";
      command = "${pkgs.github-mcp-server}/bin/github-mcp-server";
      args = [ "stdio" ];
      env.GITHUB_PERSONAL_ACCESS_TOKEN.file = config.age.secrets."mcp/paiansdevpat".path;
    };
  };
}
