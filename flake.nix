{
  description = "NixOS Server";

  inputs = {
    nixos.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixos, ... }: {
    nixosConfigurations = {
      nixos = nixos.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hardware-configuration.nix
          ./configuration.nix
          ({ ... }: {
            nix.settings.experimental-features = [ "nix-command" "flakes" ];
          })
        ];
      };
    };
  };
}
