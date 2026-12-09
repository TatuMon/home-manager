{ screencapture, ... }:
{
  imports = [
    screencapture.homeModules.screencapture
  ];

  services.screencapture.enable = true;
}
