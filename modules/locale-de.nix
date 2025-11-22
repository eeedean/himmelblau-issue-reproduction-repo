{ config, pkgs, ... }:
{
  time.timeZone = "Europe/Berlin";
  i18n.defaultLocale = "de_DE.UTF-8";
  console.earlySetup = true;
  console.keyMap = "de";
  services.xserver.xkb.layout = "de";
}
