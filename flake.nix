{
  description = "Machine — графитовый рис для NixOS: niri + Noctalia, base16 Default Dark, красный акцент";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, home-manager, ... }:
    {
      # Система: niri, tuigreet, Noctalia, тема, шрифты, терминал, Dolphin
      nixosModules.default = ./nixos;
      # Пользователь (Home Manager): конфиги niri, Noctalia, foot, neovim, GTK, обои
      homeModules.default = ./home;
      homeManagerModules.default = ./home;

      # Палитра — чтобы красить в неё и свои программы
      palette = import ./palette.nix;

      # Пример целиком; заодно проверка, что всё собирается
      nixosConfigurations.example = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./nixos
          home-manager.nixosModules.home-manager
          ./example
        ];
      };
    };
}
