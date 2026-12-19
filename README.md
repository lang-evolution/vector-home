# Andreas' Workspace

* Nix/NixOS - operating system and build system+cache 
* Eww - UI top bar
* Helix - Code Editor (non language specific configs only)
* Kitty - Terminal
* Mako - Notifications

## Setup

### 0) Create bootable NixOS USB 

Download `https://channels.nixos.org/nixos-26.11/latest-nixos-graphical-x86_64-linux.iso`
and copy it onto a usb with `dd`.

### 1) Boot onto the NixOS USB

### 2) Find the target disk

Important: ensure no important data remains on the target drive!

```bash
lsblk -f

export TARGET=/dev/SOME_DISK_FOUND_ON_LSBLK
```

### 3) Secure erase the NVMe drive (optional)

This only works if `TARGET` from the last step is `/dev/nvme<SOMETHING>`

```bash
nix-shell -p nvme-cli --run "sudo nvme format -s 2 $TARGET"
```

### 4) Partition the disk

TODO - THIS DOCUMENTATION SECTION IS INCOMPLETE

```bash
ls $TARGET && \
echo -e "size=128M,type=uefi,bootable\nsize=32G,type=linux\nsize=+,type=linux" | sudo sfdisk --wipe always "$TARGET"
```

### 5) Format the partitions

TODO - THIS DOCUMENTATION SECTION IS INCOMPLETE

### 6) Mount the partitions

TODO - THIS DOCUMENTATION SECTION IS INCOMPLETE

### 7) Auto-generate `hardware-configuration.nix`

This will update `./config/os-flake/hardware-configuration.nix`.

```bash
nixos-generate-config --flake --dir .config/os-flake
```

### 8) Install the configuration

```bash
sudo nixos install .config/os-flake#nixos
```

### 9) Boot into the new system


### 10) Clone this repository into the `ui-manager` home directory

```bash
git clone SOME_GIT_URL /home/ui-manager
```

### 11) Reboot

## Usage

### `/developer` user

`/home/developer` is mounted to `tmpfs`.

The terminal is run under `developer` by default.

All build artifacts should be cached using nix's cache system.
Nix's cache system allows packages to be built once instead of on every dev system.

### `/ui-manager` user

Note: the terminal application (kitty) starts under the developer user.

To update ui related configuration, like `/home/ui-manager/.config/hypr/hyprland.lua`:

```bash
su ui-manager
hx ~/.config/hypr/hyprland.lua
```

To update the os:

```bash
su ui-manager
cd ~/.config/os-flake
hx ~/.config/os-flake
sudo nixos-rebuild switch --flake .#nixos
```

## Resources

[mynixos.com]() - to get structure of nix configs

## TODO

* start kitty as `developer` user
* setup simplex and add first contact
* setup nix binary cache uploads, for super fast `nix run`
* assert that every git repo has a backup (two remotes at least)
* helix - add keybinding to switch projects
* helix - add keybinding to quickly commit the current buffer
