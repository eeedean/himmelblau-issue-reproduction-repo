{
  inputs,
  system,
  overlays,
  hostname,
  user,
  ...
}:
inputs.nixpkgs.lib.nixosSystem {
  system = system;
  specialArgs = {
    inherit user hostname inputs;
  };
  modules = [
    {
      nixpkgs.overlays = overlays;
      imports = [
        inputs.home-manager.nixosModules.home-manager
        inputs.disko.nixosModules.disko
        ./configuration.nix
        ./home.nix
        ./hardware.nix
        ./disko-config.nix
      ];
      system = {
        stateVersion = "25.11";
      };
      nixpkgs.config.allowUnfree = true;
    }
  ];
}
