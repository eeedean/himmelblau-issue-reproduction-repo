{ config, pkgs, ... }:
{
  nix = {
    settings = {
      trusted-users = [ "@wheel" ];
      accept-flake-config = true;
      auto-optimise-store = true;
    };

    extraOptions = ''
      experimental-features = nix-command flakes configurable-impure-env
      extra-sandbox-paths = /etc/nix
      netrc-file = /etc/nix/netrc
      impure-env = NETRC=/etc/nix/netrc
    '';

    gc = {
      automatic = true;
      options = "--delete-older-than 7d";
    };
  };
}
