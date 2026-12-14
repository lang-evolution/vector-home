{
  description = "Florid";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    rust-overlay.url = "github:oxalica/rust-overlay";
    zig-flake.url = "github:silversquirl/zig-flake";
    zls-flake.url = "github:zigtools/zls";
  };

  outputs =
    {
      self,
      nixpkgs,
      rust-overlay,
      zig-flake,
      zls-flake,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ (import rust-overlay) ];
        config = {
          allowUnfree = true;
        };
      };
    in
    {
      nixosConfigurations.florid = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit zig-flake zls-flake; };
        system = system;
        pkgs = pkgs;
        modules = [
          ./hardware_configuration.nix
          ./base.nix
        ];
      };
    };
}
