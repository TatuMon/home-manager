{ lib, pkgs, ... }:
{
  programs.starship = {
    enable = true;
    package = pkgs.starship;
    enableZshIntegration = true;
    settings = {
      format = lib.concatStrings [
        "[░▒▓](color_orange)"
        "$os"
        "[](bg:color_yellow fg:color_orange)"
        "$directory"
        "[](bg:color_green fg:color_yellow)"
        "$git_branch"
        "$git_status"
        "[](bg:color_aqua fg:color_green)"
        "$time"
        "[](bg:color_blue fg:color_aqua)"
        "$nix_shell"
        "[ ](fg:color_blue)"
        "\n"
        "$character"
      ];
      palette = "gruvboxDark";
      palettes = {
        gruvboxDark = {
          color_fg0 = "#FBF1C7";
          color_fg1 = "#090C0C";
          color_bg1 = "#3c3836";
          color_bg3 = "#665c54";
          color_blue = "#458588";
          color_aqua = "#689d6a";
          color_green = "#98971a";
          color_orange = "#d65d0e";
          color_purple = "#b16286";
          color_red = "#DB4740";
          color_yellow = "#d79921";
        };
      };
      os = {
        disabled = false;
        format = "[ $symbol ]($style)";
        style = "bg:color_orange fg:color_fg0";
        symbols = {
          "Windows" = "󰍲";
          "Ubuntu" = "󰕈";
          "SUSE" = "";
          "Raspbian" = "󰐿";
          "Mint" = "󰣭";
          "Macos" = "󰀵";
          "Manjaro" = "";
          "Linux" = "󰌽";
          "Gentoo" = "󰣨";
          "Fedora" = "󰣛";
          "Alpine" = "";
          "Amazon" = "";
          "Android" = "";
          "AOSC" = "";
          "Arch" = "󰣇";
          "Artix" = "󰣇";
          "EndeavourOS" = "";
          "CentOS" = "";
          "Debian" = "󰣚";
          "Redhat" = "󱄛";
          "RedHatEnterprise" = "󱄛";
          "Pop" = "";
        };
      };
      directory = {
        style = "fg:color_fg0 bg:color_yellow";
        format = "[ $path ]($style)";
        truncation_length = 3;
        truncation_symbol = "…/";
      };
      nix_shell = {
        disabled = false;
        style = "fg:color_fg0 bg:color_blue";
        format = lib.concatStrings [
          "[ 󱄅 ]($style)"
        ];
      };
      git_branch = {
        symbol = "";
        style = "bg:color_green";
        format = "[[ $symbol $branch ](fg:color_fg0 bg:color_green)]($style)";
      };
      git_status = {
        style = "bg:color_green";
        format = "[[($all_status$ahead_behind )](fg:color_fg0 bg:color_green)]($style)";
      };
      nodejs = {
        symbol = "";
        style = "bg:#212736";
        format = "[[ $symbol ($version) ](fg:#769ff0 bg:#212736)]($style)";
      };
      rust = {
        symbol = "";
        style = "bg:#212736";
        format = "[[ $symbol ($version) ](fg:#769ff0 bg:#212736)]($style)";
      };
      golang = {
        symbol = "";
        style = "bg:#212736";
        format = "[[ $symbol ($version) ](fg:#769ff0 bg:#212736)]($style)";
      };
      php = {
        symbol = "";
        style = "bg:#212736";
        format = "[[ $symbol ($version) ](fg:#769ff0 bg:#212736)]($style)";
      };
      time = {
        disabled = false;
        time_format = "%R"; # Hour:Minute Format
        style = "bg:color_aqua";
        format = "[[ 󰅐 $time ](fg:color_fg0 bg:color_aqua)]($style)";
      };
    };
  };
}
