{ inputs, ... }: {
  flake = {
    nixosConfigurations.vanilla = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      ./configuration.nix
    ];
    };
  };
}