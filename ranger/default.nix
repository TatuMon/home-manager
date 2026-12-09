{
  pkgs,
  lib,
  config,
  ...
}:
{
  programs.ranger = {
    enable = true;
    settings = {
      preview_images = true;
      preview_images_method = "kitty";
    }
    // (lib.optionalAttrs config.programs.pistol.enable {
      preview_script = "${config.programs.pistol.package}/bin/pistol";
    });
    extraConfig = ''
      default_linemode devicons2
      set sort most-used
    '';
    plugins = import ./plugins.nix { pkgs = pkgs; };
  };
}
