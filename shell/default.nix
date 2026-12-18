# Shell configuration and some related tools
{
  pkgs,
  lib,
  config,
  ...
}:
let
  isZshEnabled = config.home.shell.enableZshIntegration;
in
{
  home = {
    shell.enableZshIntegration = true;
    sessionPath = [
      "${config.home.homeDirectory}/.nix-profile/bin"
    ];
    packages = with pkgs; [
      just
      fzf
      trash-cli
      tldr
      eza
      tree
    ];
  };

  programs.zsh = {
    enable = isZshEnabled;
    dotDir = config.home.homeDirectory;
    package = pkgs.zsh;
    enableCompletion = true;
    completionInit = "autoload -U compinit && compinit -i";
    profileExtra =
      (
        if pkgs.stdenv.hostPlatform.isDarwin then
          ''
            # MacOS 27.2 broke my Homebrew paths
            eval "$(/opt/homebrew/bin/brew shellenv)"
          ''
        else
          ""
      )
      + ''
        if command -v nix-your-shell > /dev/null; then
          nix-your-shell zsh | source /dev/stdin
        fi
      '';
    initContent =
      (
        if pkgs.stdenv.hostPlatform.isDarwin then
          ''
            # MacOS updates usually breaks Nix, and this is a possible fix
            # https://github.com/NixOS/nix/issues/3616#issuecomment-2743947492
            [[ ! $(command -v nix) && -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]] && source '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
          ''
        else
          ""
      )
      + ''
        tmux a || tmux
      '';
    shellAliases = {
      rm = "echo 'Use of rm is discouraged. Use trash-* commands instead.'; false";
      ls = "eza";
    }
    // (lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      nosleep = "caffeinate -d -i -t 7200";
    });
    history = {
      append = true;
      extended = true;
      ignoreAllDups = true;
      share = false;
    };
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;
    autosuggestion.enable = true;
  };

  programs.nix-your-shell = {
    enable = true;
    enableZshIntegration = isZshEnabled;
  };
  programs.zoxide = {
    enable = true;
    enableZshIntegration = isZshEnabled;
  };
  programs.btop.enable = true;
  programs.ripgrep.enable = true;
  programs.fd.enable = true;
  programs.fastfetch = import ./fastfetch.nix;
}
