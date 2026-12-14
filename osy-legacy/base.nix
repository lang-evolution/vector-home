(
  {
    config,
    pkgs,
    lib,
    # zig-flake,
    # zls-flake,
    ...
  }:
  {
    hardware.openrazer.enable = true;
    hardware.sane.enable = true;

    system.stateVersion = "26.05";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

    virtualisation.docker.enable = true;
    programs.ssh.startAgent = true;

    environment.systemPackages = with pkgs; [
      (pkgs.rust-bin.stable.latest.default.override {
        extensions = [
          "llvm-tools-preview"
        ];
        targets = [
          "wasm32-unknown-unknown"
          "x86_64-unknown-linux-musl"
        ];
      })
      asdf-vm
      blender
      brightnessctl
      bun
      chromium
      clang
      cmake
      cryptsetup
      discord-ptb
      eww
      ffmpeg_6
      file-roller
      firefox
      fuse3
      gcc
      git
      glibc
      gnucobol
      gnumake
      helix
      htop
      hyprland
      hyprlauncher
      hyprpaper
      inetutils
      inkscape
      inotify-tools
      kitty
      lldb
      mako
      nil
      p7zip
      pciutils
      python3
      rclone
      ripgrep
      rust-analyzer
      sbctl
      simplex-chat-desktop
      stdenv.cc.cc.lib
      taplo
      telegram-desktop
      thunar
      udev
      usbutils
      vscodium
      wget
      zig
      # zig-flake.packages.${system}.nightly
      zls
      # zls-flake.packages.${system}.zls
      zsh
    ];

    users.users.axiom = {
      isNormalUser = true;
      extraGroups = [
        "lp"
        "openrazor"
        "audio"
        "dfu_utils"
        "docker"
        "jackaudio"
        "networkmanager"
        "video"
        "wheel"
        "wireshark"
      ];
      createHome = true;
      initialHashedPassword = "$6$DsiYUa59CjOWxuok$fjBCCHzjZMW2rWtJn7eArKoRPThEcU5N0cAjqxjUFNj7EkHf4uFJtBLt9bL0AsV6NQ.flIh1i/7ba182Jsn421";
    };

    users.users.andreas = {
      isNormalUser = true;
      extraGroups = [
        "audio"
        "dfu_utils"
        "docker"
        "jackaudio"
        "networkmanager"
        "video"
        "wheel"
        "wireshark"
      ];
      createHome = true;
      initialHashedPassword = "$6$DsiYUa59CjOWxuok$fjBCCHzjZMW2rWtJn7eArKoRPThEcU5N0cAjqxjUFNj7EkHf4uFJtBLt9bL0AsV6NQ.flIh1i/7ba182Jsn421";
    };

    users.users.lang-evolution = {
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
      createHome = true;
      initialHashedPassword = "$6$DsiYUa59CjOWxuok$fjBCCHzjZMW2rWtJn7eArKoRPThEcU5N0cAjqxjUFNj7EkHf4uFJtBLt9bL0AsV6NQ.flIh1i/7ba182Jsn421";
    };

    environment.variables = with pkgs; {
      PATH = "$PATH:/run/opengl-driver/lib:${cudatoolkit}/bin:$HOME/.local/bin";
      # LD_LIBRARY_PATH = "${cudatoolkit}/lib64:${linuxPackages.nvidia_x11}/lib:$LD_LIBRARY_PATH";
      CUDA_PATH = "${cudaPackages.cudatoolkit}";
    };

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

    networking.hostName = "vector"; # Define your hostname.
    networking.networkmanager.enable = true;
    networking.firewall.checkReversePath = false;
    networking.firewall.enable = true;
    # networking.firewall.enable = false;
    networking.firewall.allowedTCPPorts = [ ];
    
    boot.kernel.sysctl."net.ipv4.ip_forward" = 1;

    # networking.interfaces.enp58s0.ipv4.addresses = [
    #   {
    #     address = "192.168.178.2";
    #     prefixLength = 24;
    #   }
    # ];

    # Bootloader.
    boot.loader.efi.canTouchEfiVariables = true;

    # ---- DISABLE SECURE BOOT FOR NOW

    # Lanzaboote currently replaces the systemd-boot module.
    # This setting is usually set to true in configuration.nix
    # generated at installation time. So we force it to false
    # for now.
    # boot.loader.systemd-boot.enable = lib.mkForce false;

    # boot.lanzaboote = {
    #   enable = true;
    #   pkiBundle = "/var/lib/sbctl";
    # };
    #
    # ---- DISABLE SECURE BOOT FOR NOW

    boot.loader.systemd-boot.enable = lib.mkForce true;

    # Select internationalisation properties.
    i18n.defaultLocale = "en_US.UTF-8";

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

    # --- Sound System ---
    # PipeWire is the modern sound server that works well on Wayland.
    security.rtkit.enable = true;

    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

    services.xserver = {
      enable = true;
      displayManager.lightdm.enable = false;
    };

    # --- XDG Portals ---
    # XDG portals are essential for Wayland applications to interact
    # with the desktop environment (e.g., file dialogs, screenshots).
    xdg.portal = {
      enable = true;
      wlr.enable = true; # Enable the wlroots-specific portal implementation
      # Add other portals as needed, e.g., for GTK or KDE.
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
      ];
    };

    time.timeZone = "Europe/Berlin";

    # ------------------------------------ GPU Section

    # Enable OpenGL
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    # Load nvidia driver for Xorg and Wayland
    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
      modesetting.enable = true;
      open = true;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.beta;
    };

    programs.nix-ld.enable = true;
    programs.nix-ld.libraries = with pkgs; [
      vulkan-tools
      vulkan-loader
      vulkan-validation-layers
      vulkan-headers
    ];

    services.chrony.enable = true;

    services.logind.settings.Login.HandleLidSwitch = "poweroff";

    # services.greetd = {
    #   enable = true;
    #   settings = {
    #     # Configure the initial session for autologin
    #     default_session = {
    #       command = "${pkgs.hyprland}/bin/start-hyprland";
    #       user = "lang-evolution";
    #     };
    #   };
    # };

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

    programs.fuse.userAllowOther = true;

    # Wayland-specific env vars
    environment.sessionVariables = {
      WLR_NO_HARDWARE_CURSORS = "1"; # fixes invisible cursor
      NIXOS_OZONE_WL = "1"; # Electron apps on Wayland
      GBM_BACKEND = "nvidia-drm";
      __GLX_VENDOR_LIBRARY_NAME = "nvidia";
      LIBVA_DRIVER_NAME = "nvidia";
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

    hardware.enableRedistributableFirmware = true; # Required for some USB chips

    programs.starship.enable = true;

    # 1. Force the CPU into an efficient state
    powerManagement.cpuFreqGovernor = "powersave";

    # 2. Aggressively clamp the hardware performance via TLP
    services.tlp = {
      enable = true;
      settings = {
        # Prevent the Intel CPU from aggressively boosting clocks
        INTEL_GPU_MIN_FREQ_ON_AC = 300;
        INTEL_GPU_MAX_FREQ_ON_AC = 800;

        # Limit the maximum scale of CPU performance to 70%
        # This kills heat spikes completely, keeping fans silent
        CPU_MAX_PERF_ON_AC = 70;
        CPU_MAX_PERF_ON_BAT = 60;

        # Tell Intel's hardware to prioritize quiet/cool operation over performance
        CPU_ENERGY_PERF_POLICY_ON_AC = "power";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
      };
    };

    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true;

    services.blueman.enable = true;
  }
)
