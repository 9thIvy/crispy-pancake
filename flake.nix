{
  description = "NixOS configurations";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/26.05";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        ./hosts/vanilla/nixos.nix
      ];
    };
}