{
  config,
  modulesPath,
  pkgs,
  lib,
  hostname,
  user,
  ...
}: let
  kver = config.boot.kernelPackages.kernel.version;
in {
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  boot = lib.mkMerge [
    (lib.mkIf ((lib.versionAtLeast kver "5.17") && (lib.versionOlder kver "6.1")) {
      kernelParams = ["initcall_blacklist=acpi_cpufreq_init"];
      kernelModules = ["amd-pstate"];
    })
    (lib.mkIf ((lib.versionAtLeast kver "6.1") && (lib.versionOlder kver "6.3")) {
      kernelParams = ["amd_pstate=passive"];
    })
    (lib.mkIf (lib.versionAtLeast kver "6.3") {
      kernelParams = ["amd_pstate=active"];
    })
    {
      initrd.availableKernelModules = ["xhci_pci" "ahci" "nvme" "thunderbolt" "usb_storage" "sd_mod"];
      initrd.kernelModules = [];
      initrd.systemd.enable = true;
      kernelModules = ["kvm-amd"];
      extraModulePackages = [];
      loader.systemd-boot.enable = true;
    }
  ];
  environment.systemPackages = [ pkgs.tpm2-tss ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

  services.logind.settings.Login.HandleLidSwitch = lib.mkDefault "lock";

  hardware.trackpoint = {
    device = lib.mkDefault "TPPS/2 Elan TrackPoint";
    enable = lib.mkDefault true;
    emulateWheel = lib.mkDefault true;
  };

  services.tlp.enable = !config.services.power-profiles-daemon.enable;
  services.fstrim.enable = lib.mkDefault true;

  services.xserver.videoDrivers = lib.mkDefault ["modesetting"];
  hardware.graphics = {
    enable = lib.mkDefault true;
    enable32Bit = lib.mkDefault true;
  };

  hardware.amdgpu.initrd.enable = lib.mkDefault true;

  services.fprintd.enable = lib.mkDefault true;

  networking = {
    networkmanager.enable = true;
    hostName = hostname;

    useDHCP = false;
    interfaces.wlan0.useDHCP = true;
  };
  systemd.sleep.extraConfig = ''
    AllowSuspend=no
    AllowHibernation=no
    AllowHybridSleep=no
    AllowSuspendThenHibernate=no
  '';
}
