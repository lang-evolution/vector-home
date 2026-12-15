# Andreas' Workspace

* Eww - UI top bar
* Helix - Code Editor (non language specific configs only)
* Kitty - Terminal
* Mako - Notifications

## STYLE

Programming specific configuration (like helix language servers) do
not go in here. They should be added to the project to facilitate
ease of collaboration.

todo style:

* [goal] - [how]

## TODO

* use `nix run github....` to setup 'batteries inclucded' projects
* make a flake-based tmpos system with no persistence EXCEPT nix cache
* reconfigure `~/.config/os-flake` and install a fresh tmp os to a new partition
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
* edit simplex flake to allow nix run git:...
* setup tigerbeetle accounting
* restore stoand email from ios keystore (or exact name)
* setup nix binary cache uploads, for super fast `nix run`

## Resources

mynixos.com - to get structure of nix configs


## Style guide

* nix packages that are not needed for gui apps
  should be invoked on demand (see `./.custom-commands/pj`)
