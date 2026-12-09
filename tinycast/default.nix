{ pkgs, lib, ... }:
{
  config = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
    home.packages = with pkgs; [
      tinycast
    ];

    home.file = {
      ".config/tinycast/settings.json".source = ./settings.json;
      ".config/tinycast-beta/settings.json".source = ./settings.json;
    };
  };
}
