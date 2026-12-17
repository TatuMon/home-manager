{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = {
      url = "github:ryantm/agenix/0.18.0";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    nixvim = {
      url = "github:nix-community/nixvim/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    caddy-nix = {
      url = "github:TatuMon/caddy-nix/v0.0.1";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    screencapture = {
      url = "github:TatuMon/nix-screencapture/v0.1.1";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        nixpkgs-unstable.follows = "nixpkgs-unstable";
      };
    };
    agentic-nix = {
      url = "github:TatuMon/agentic-nix/v0.1.0";
    };
    wallpapers = {
      url = "github:TatuMon/wallpapers";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    with inputs;
    let
      pkgs = import nixpkgs {
        config.allowUnfree = true;
      };
      unstablePkgs = import nixpkgs-unstable {
        config.allowUnfree = true;
      };
    in
    {
      homeConfigurations.tatumon = home-manager.lib.homeManagerConfiguration {
        pkgs = pkgs;
        extraSpecialArgs = {
          inherit nixvim;
          inherit unstablePkgs;
          inherit agenix;
          inherit caddy-nix;
          inherit screencapture;
          inherit agentic-nix;
          inherit wallpapers;
        };
        modules = [
          ./home.nix
          ./age
          ./nix
          ./git
          ./kitty
          ./nixvim
          ./starship
          ./caddy
          ./shell
          ./tmux
          ./newsboat
          ./aerospace
          ./screencapture
          ./ranger
          ./agentic
          ./tinycast
          ./wallpapers
          ./nix-shells
        ];
      };
    };
}
