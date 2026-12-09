{
  pkgs,
  ...
}:
{
  home.username = "tatumon";
  home.homeDirectory = "/Users/tatumon";
  home.stateVersion = "24.11"; # Please read the comment before changing.
  home.packages = with pkgs; [
    ###################
    ### PROGRAMMING ###
    ###################
    docker
    (php84.withExtensions (
      { enabled, all }:
      enabled
      ++ [
        all.gd
        all.imagick
        all.opcache
      ]
    ))
    php84.packages.composer
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
  };
  programs.home-manager.enable = true;
}
