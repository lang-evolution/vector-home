{
  config,
  lib,
  modulesPath,
  ...
}:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  services.logind.settings.Login.HandleLidSwitch = "poweroff";

  boot.initrd.availableKernelModules = [
    "vmd"
    "xhci_pci"
    "thunderbolt"
    "nvme"
    "usb_storage"
    "usbhid"
    "sd_mod"
    "rtsx_pci_sdmmc"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [
    "kvm-intel"
    "nvidia"
    "nvidia-modeset"
    "nvidia-uvm"
    "nvidia-drm"
  ];
  boot.extraModulePackages = [ ];
  boot.tmp.useTmpfs = true;

  boot.kernelParams = [
    "pcie_aspm=off"
    "button.lid_init_state=open"
    "video=efifb"
    "video=vesafb"
    "nvidia-drm.modeset=1"
  ];

  fileSystems."/home/axiom" = {
    device = "none";
    fsType = "tmpfs";
    options = [
      "size=3G"
    ];
  };

  fileSystems."/" = {
    device = "/dev/mapper/nixos_data_project";
    fsType = "ext4";
  };

  boot.initrd.luks.devices."nixos_data_project".device = "/dev/nvme0n1p2";

  fileSystems."/boot" = {
    device = "/dev/disk/by-label/nixos_boot";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
