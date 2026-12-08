{
  description = "MSI Vector 17HX Laptop";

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
      nixosConfigurations.vector = nixpkgs.lib.nixosSystem {
        system = system;
        pkgs = pkgs;
        module = [
          # ./hardware_configuration.nix
          # ./base.nix
        ];
      };
    };
}
