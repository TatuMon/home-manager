{ unstablePkgs, lib, ... }:
{
  programs.kitty = {
    enable = true;
    font = {
      name = "AtkynsonMono Nerd Font";
      package = unstablePkgs.nerd-fonts.atkynson-mono;
    };
    package = unstablePkgs.kitty;
    darwinLaunchOptions = lib.optionals unstablePkgs.stdenv.hostPlatform.isDarwin [
      "--title 'ナビ'" # NAVI
    ];
  };
}
