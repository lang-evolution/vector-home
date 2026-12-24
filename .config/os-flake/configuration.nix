# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  lib,
  pkgs,
  system,
  ...
}:
{
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernel.sysctl."net.ipv4.ip_forward" = 1;

  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?

  # -------------------------- LOCALIZATION

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  services.automatic-timezoned.enable = true;

  # -------------------------- VIRTUALIZATION

  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "user-with-access-to-virtualbox" ];

  # -------------------------- PACKAGES
  #
  # style reminder: packages needed for a project should
  # be loaded on demand and not hardcoded here

  environment.systemPackages = with pkgs; [
    config.boot.kernelPackages.digimend
    brightnessctl
    chromium
    cryptsetup
    eww
    ffmpeg_6
    file-roller
    firefox
    fuse3
    git
    helix
    htop
    hyprland
    hyprlauncher
    hyprpaper
    hyprcursor
    inetutils
    inotify-tools
    ghostty
    kitty
    mako
    nil
    p7zip
    pciutils
    python3
    rclone
    ripgrep
    sbctl
    udev
    usbutils
    wget
    wl-clipboard
    starship
  ];
  # -------------------------- USER

  # ui-manager / developer setup is designed
  # to keep ui-specific configuration from mixing
  # with development tool binaries and configuration
  users.users.ui-manager = {
    createHome = true;
    isNormalUser = true;
    extraGroups = [
      "audio"
      "dfu_utils"
      "docker"
      "jackaudio"
      "lp"
      "networkmanager"
      "scanner"
      "video"
      "wheel"
      "wireshark"
    ];
  };

  users.users.developer = {
    createHome = true;
    isNormalUser = true;
    extraGroups = [
      "audio"
      "dfu_utils"
      "docker"
      "jackaudio"
      "lp"
      "networkmanager"
      "scanner"
      "video"
      "wheel"
      "wireshark"
    ];
  };

  # -------------------------- NIX

  nixpkgs.hostPlatform = lib.mkDefault system;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    substituters = [
      "https://cache.nixos.org/"
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPSg4ndgN7CFOA"
      "hydra.iohk.io:f/Ea+s+dFdK+Ko0PQ0MDT5iBDBuxc+MGUo8KctK7cPY"
    ];
  };

  virtualisation.docker.enable = true;

  # -------------------------- NETWORK

  networking = {
    hostName = "vector";
    firewall = {
      allowedTCPPorts = [ ];
      checkReversePath = false;
      enable = true;
    };
    networkmanager.enable = true;
  };

  # -------------------------- PRINTING

  services.ipp-usb.enable = true;
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
      hplip
    ];
    startWhenNeeded = false;
  };

  # -------------------------- SOUND

  # PipeWire is the modern sound server that works well on Wayland.
  security.rtkit.enable = true;

  services.xserver = {
    enable = true;
    displayManager.lightdm.enable = false;
    # Configure keymap in X11
    xkb = {
      layout = "us";
      variant = "";
    };
  };

  # --- XDG Portals ---
  # XDG portals are essential for Wayland applications to interact
  # with the desktop environment (e.g., file dialogs, screenshots).
  xdg.portal = {
    enable = true;
    wlr.enable = true; # Enable the wlroots-specific portal implementation
    # Add other portals as needed, e.g., for GTK or KDE.
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
    ];
    config.common = {
      default = [ "gtk" ];
    };
  };

  services.xserver.digimend.enable = true;

  # Enable OpenGL
  hardware = {
    openrazer.enable = true;
    sane.enable = true;
    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };

  programs = {
    starship.enable = true;
    fuse.userAllowOther = true;
    ssh.startAgent = true;
    nix-ld.enable = true;
    nix-ld.libraries = with pkgs; [
      vulkan-tools
      vulkan-loader
      vulkan-validation-layers
      vulkan-headers
    ];

    hyprland = {
      enable = true;

      # set the flake package
      # package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      # # make sure to also set the portal package, so that they are in sync
      # portalPackage =
      #   inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;

      xwayland.enable = true; # Xwayland can be disabled.
      withUWSM = true; # recommended for most users
    };
  };

  services.chrony.enable = true;

  # Sound
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # Disable due to env var conflict: LD_LIBRARY_PATH
    # If you use JACK applications, you can also enable this:
    # jack.enable = true;
  };

  environment.variables = with pkgs; {
    PATH = "$PATH:/run/opengl-driver/lib:${cudatoolkit}/bin:$HOME/.local/bin";
    # LD_LIBRARY_PATH = "${cudatoolkit}/lib64:${linuxPackages.nvidia_x11}/lib:$LD_LIBRARY_PATH";
    CUDA_PATH = "${cudaPackages.cudatoolkit}";
  };

  # Wayland-specific env vars
  environment.sessionVariables = {
    WLR_NO_HARDWARE_CURSORS = "1"; # fixes invisible cursor
    NIXOS_OZONE_WL = "1"; # Electron apps on Wayland
  };

  # Fonts
  fonts = {
    packages = with pkgs; [
      nerd-fonts.fira-code
      fira-code-symbols
    ];
    fontDir.enable = true;
    fontconfig = {
      defaultFonts = {
        monospace = [ "FiraCode Nerd Font Mono" ];
      };
    };
  };

  services.blueman.enable = true;

  # Gpu

  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.beta;
  };

  # Load nvidia driver for Xorg and Wayland
  services.xserver.videoDrivers = [ "nvidia" ];
}
