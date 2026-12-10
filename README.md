# Minimalistic NixOS and Hyprland WM Home Config

* Eww - UI top bar
* Helix - Code Editor (non language specific configs only)
* Kitty - Terminal
* Mako - Notifications

## STYLE

Device specific config does not go here,
it's in a separate `lang-evolution/`

## TODO

* move as much as possible into the "bootstrap-<device>" flakes

* experiment with tmp centered workflow
  * create a system for persisting only the minimal ~/.config items

<!-- * separate users for desktop management and terminal -->
  <!-- * `ui-config` -->
  <!-- * `work` - is the default user for the terminal, and has a tmp home dir -->
  <!-- * `personal` - is a temporary overlay over the work directory -->

* separate personal data from work data
  * overlayfs for config management - 
  * get `~/.config/os-flake` working again
  * Experiment with a zero-persistence workflow (only config dir is persisted)
* assert that every git repo has a backup (two remotes at least)
* amnesiac account + fresh "open" user (to clear the mess in the home dir)
* custom black/white cursor in inkscape
* Use `~/<project>/.helix/languages.toml` instead `~/.config/helix/languages.toml`
* helix - do not ignore ~/.* files
* Experiment with guix and see if it is suitable for project build scripts

## Resources

mynixos.com - to get structure of nix configs


## Style guide

* nix packages that are not needed for gui apps
  should be invoked on demand (see `./.custom-commands/pj`)
