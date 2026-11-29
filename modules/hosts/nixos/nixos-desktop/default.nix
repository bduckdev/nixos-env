{ inputs, config, ... }:
{
  flake.nixosConfigurations.nixos-desktop = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };

    modules = [
      config.flake.nixosModules.nixos-common
      config.flake.nixosModules.nixos-desktop-hardware

      {

        networking = {
          hostName = "nixos-desktop";
          networkmanager = {
            enable = true;
            settings.main.no-auto-default = "*";
            ensureProfiles.profiles.enp7s0 = {
              connection = {
                id = "enp7s0";
                type = "ethernet";
                interface-name = "enp7s0";
                autoconnect = true;
              };
              ipv4 = {
                method = "manual";
                addresses = "192.168.1.69/24";
                gateway = "192.168.1.1";
              };
              ipv6.method = "link-local";
            };
          };

          nameservers = [
            "192.168.1.1"
            "1.1.1.1"
          ];
        };

        programs = {
          gamemode.enable = true;
          gamescope = {
            enable = true;
            #capSysNice = true;
            enableWsi = true;
          };
          steam = {
            enable = true;
            gamescopeSession = {
              enable = true;
              args = [
                "--hdr-enabled"
                "--adaptive-sync"
              ];
              steamArgs = [
                "-gamepadui"
                #"-tenfoot"
                "-pipewire-dmabuf"
              ];
            };
          };
        };

        hardware.graphics.enable32Bit = true;

        services = {
          displayManager = {
            autoLogin = {
              enable = true;
              user = "bduck";
            };

            defaultSession = "plasma";
          };

          openssh = {
            enable = true;
            openFirewall = true;
            settings = {
              PasswordAuthentication = false;
              KbdInteractiveAuthentication = false;
              PermitRootLogin = "no";
            };
          };

          xserver.videoDrivers = [ "amdgpu" ];
        };

        systemd.sleep.settings.Sleep = {
          AllowHibernation = "no";
          AllowSuspend = "no";
          AllowHybridSleep = "no";
          AllowSuspendThenHibernate = "no";
        };

        system.stateVersion = "26.05"; # Keep the version from the first install.
      }
      {
        # Sunshine - need to separate later
        services.sunshine = {
          enable = true;
          autoStart = true;
          capSysAdmin = true;
          openFirewall = false;
        };

        # Allow Sunshine to emulate controllers, mouse and keyboard.
        users.users.bduck.extraGroups = [ "uinput" ];

        # Allow Sunshine's streaming ports on the Tailscale interface.
        networking.firewall.interfaces.tailscale0 = {
          allowedTCPPorts = [
            47984
            47989
            48010
          ];

          allowedUDPPorts = [
            47998
            47999
            48000
            48002
            48010
          ];
        };
      }
    ];
  };
}
