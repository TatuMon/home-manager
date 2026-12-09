{
  pkgs,
  lib,
  config,
  ...
}:
{
  programs.ranger = {
    enable = true;
    settings = lib.optionalAttrs config.programs.kitty.enable {
      preview_images = true;
      preview_images_method = "kitty";
    };
    extraConfig = ''
      default_linemode devicons2
      set sort most-used
    '';
    plugins = import ./plugins.nix { pkgs = pkgs; };
  };
}
