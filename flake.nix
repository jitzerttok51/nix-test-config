{
    description = "Example config";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    };

    outputs = { self, nixpkgs, ... }@inputs: let
        system = "x86_64-linux"; in {
        nixosConfigurations.nix-test-vm = nixpkgs.lib.nixosSystem {
            inherit system;
            modules = [
                ./configuration.nix
            ];
        };
    };
}