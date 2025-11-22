{config, lib, pkgs, modulesPath, hostname, user, ...}:
{
  imports = [ 
    ../../modules/nix-settings.nix 
    ../../modules/himmelblau.nix
    ../../modules/plasma6.nix
    ../../modules/locale-de.nix
  ];
  networking.hostName = hostname;

  environment.systemPackages = with pkgs; [ git gnupg htop pciutils vim ];
  programs.zsh.enable = true;
  programs.firefox.enable = true;
  services.openssh.enable = true;

  security.sudo.wheelNeedsPassword = false;

  users.users.${user} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
    ];
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 probably-not-a-key dean.eckert@mycorp.example"
    ];
    initialPassword = "hello-from-the-other-side";
  };
}
