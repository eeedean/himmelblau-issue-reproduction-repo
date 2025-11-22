{
  lib,
  pkgs,
  user,
  hostname,
  inputs,
  ...
}: {
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.extraSpecialArgs = {
    inherit user inputs;
  };
  home-manager.users."${user}" = {pkgs, ...}:{
    imports = [
      ../../modules/home-manager/tmux.nix
      ../../modules/home-manager/git.nix
      ../../modules/home-manager/zsh.nix
      ../../modules/home-manager/nvim.nix
      ../../modules/home-manager/direnv.nix
      ../../modules/home-manager/kitty.nix
    ];
    home = {
      stateVersion = "25.11";
      packages = with pkgs; [enpass];
    };
  };
}
