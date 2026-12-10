{
  wallpapers,
  pkgs,
  config,
  ...
}:
let
  wallpapersPkgs = wallpapers.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  home.file."${config.xdg.userDirs.pictures}/Wallpapers".source = wallpapersPkgs;
}
