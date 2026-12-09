{ pkgs, config, ... }:
{
  age.secrets."github/token" = {
    file = ./../secrets/githubtoken.age;
    path = "${config.home.homeDirectory}/.config/nix/.githubtoken";
  };

  nix = {
    package = pkgs.nix;
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    extraOptions = ''
      !include ${config.age.secrets."github/token".path}
    '';
  };

  nixpkgs.config = {
    allowUnfree = true;
    allowUnfreePredicate = (_: true);
  };
}
