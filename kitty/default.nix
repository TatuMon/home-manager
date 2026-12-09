{ unstablePkgs, ... }:
{
  programs.kitty = {
    enable = true;
    font = {
      name = "AtkynsonMono Nerd Font";
      package = unstablePkgs.nerd-fonts.atkynson-mono;
    };
    package = unstablePkgs.kitty;
  };
}
