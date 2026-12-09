{ unstablePkgs, pkgs, ... }:
{
  programs.aerospace = {
    enable = pkgs.stdenv.hostPlatform.isDarwin;
    launchd.enable = true;
    package = unstablePkgs.aerospace;
    settings = builtins.fromTOML (builtins.readFile ./aerospace.toml);
  };
}
