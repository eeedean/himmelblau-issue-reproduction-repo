{
  description = "Deans NixOS-Hosts";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/a8d610af3f1a5fb71e23e08434d8d61a466fc942";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware.url = "github:NixOS/nixos-hardware";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-anywhere = {
      url = "github:numtide/nixos-anywhere";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.disko.follows = "disko";
    };
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    himmelblau = {
      url = "github:himmelblau-idm/himmelblau/stable-2.x";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = inputs @ {
    self,
    nixpkgs,
    nixos-hardware,
    home-manager,
    disko,
    nixvim,
    ...
  }: let
    x86_64-linux = "x86_64-linux";
    aarch64-linux = "aarch64-linux";
    aarch64-darwin = "aarch64-darwin";

    overlays = [
      (final: prev: {
      })
    ];

    thinkpadz13-hostname = "thinkpadz13";

    pkgsFor = system:
      import nixpkgs {
        inherit system overlays;
      };
    forAllSystems = function:
      nixpkgs.lib.genAttrs ["aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux"] (system:
        function {
          inherit system;
          pkgs = pkgsFor system;
        });
  in {
    nixosConfigurations.${thinkpadz13-hostname} = import ./hosts/thinkpadz13 {
      inherit inputs overlays;
      system = x86_64-linux;
      user = "dean";
      hostname = thinkpadz13-hostname;
    };
    formatter = forAllSystems ({pkgs, ...}: pkgs.alejandra);
  };
}
