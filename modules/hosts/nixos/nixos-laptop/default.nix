{ inputs, config, ... }:
{
  flake.nixosConfigurations.nixos-laptop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };

    modules = [
      config.flake.nixosModules.nixos-common
      config.flake.nixosModules.nixos-laptop-hardware

      {
        networking = {
          hostName = "nixos-laptop";
          networkmanager.enable = true;
        };

        programs.moonlight-qt = {
          enable = true;
          capSysNice = true;
        };

        system.stateVersion = "26.05";
      }
    ];
  };
}
