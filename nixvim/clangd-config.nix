{
  pkgs,
  lib,
  ...
}:
let
  configPath =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "Library/Preferences/clangd/config.yaml"
    else
      ".config/clangd/config.yaml";
in
{
  config.home.file.${configPath}.text = ''
    CompileFlags:
      Add: [-std=c99, -Wall, -Wextra, -Wpedantic, -xc]

    Diagnostics:
      UnusedIncludes: Strict
      MissingIncludes: Strict

    Index:
      Background: Build
  '';
}
