{ config, pkgs, ... }:
{
  services.libinput.enable = true;
  services.desktopManager.gnome.enable = true;
  services.displayManager.gdm.enable = true;

  services.xserver.xkb.layout = "de";
  
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
