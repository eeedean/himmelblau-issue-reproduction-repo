{
  config,
  lib,
  pkgs,
  user,
  ...
}: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      update = "sudo nixos-rebuild switch --flake ~/deans-nix";
    };
    history.size = 10000;
  };
}
