{
  agenix,
  config,
  pkgs,
  ...
}:
{
  imports = [
    agenix.homeManagerModules.default
  ];

  age = {
    identityPaths = [ (/. + "${config.home.homeDirectory}/.ssh/tatumonage") ];
  };

  home.packages = with pkgs; [
    age
  ];
}
