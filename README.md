# Andreas' Workspace

* Eww - UI top bar
* Helix - Code Editor (non language specific configs only)
* Kitty - Terminal
* Mako - Notifications

## Usage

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

`.config/os-flake/hardware-configuration.nix` is in `.gitignore` and must be auto generated.

```bash
nixos-generate-config --flake --dir .config/os-flake
```

### 8) Install the configuration

```bash
sudo nixos install .config/os-flake#nixos
```

### 9) Boot into the new system


### 10) Clone this repository into the home directory

```bash
git clone SOME_GIT_URL $HOME
```

### 11) Reboot

### 12) DONE!

## STYLE

Programming specific configuration (like helix language servers) do
not go in here. They should be added to the project to facilitate
ease of collaboration.

todo style:

* [goal] - [how]

## TODO

0) learn sia and backup+encrypt sensitive data on sia + 
1) sia nix cache
2) ramdisk dev env
2) sia `nix run <`


* modify the hyprland app laucher, to suggest apps (like inkscape)
  that are not necessarily actually installed on the machine,
  but will be installed on demand if selected.

* use `nix run github....` to setup 'batteries inclucded' projects
* make a flake-based tmpos system with no persistence EXCEPT nix cache
* prevent forgetting to commit - make all projects submodules of this project
* prevent sensitive data being persisted - create a "sensitive" overlay account
* assert that every git repo has a backup (two remotes at least)
* amnesiac account + fresh "open" user (to clear the mess in the home dir)
* custom black/white cursor in inkscape
* Use `~/<project>/.helix/languages.toml` instead `~/.config/helix/languages.toml`
* helix - do not ignore ~/.* files
* Experiment with guix and see if it is suitable for project build scripts
* helix - add keybinding to switch projects
* helix - add keybinding to quickly commit the current buffer
* helix - statusline git status?
* setup tigerbeetle accounting
* restore stoand email from ios keystore (or exact name)
* setup nix binary cache uploads, for super fast `nix run`
* setup simplex and add first contact

## Resources

mynixos.com - to get structure of nix configs


## Style guide

* nix packages that are not needed for gui apps
  should be invoked on demand (see `./.custom-commands/pj`)
