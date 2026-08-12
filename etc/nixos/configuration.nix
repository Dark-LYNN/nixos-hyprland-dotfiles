{ config, pkgs, inputs, ... }:

{
  imports = [
    ./automation.nix
    ./environment.nix
    ./hardware.nix
    ./hardware-configuration.nix
    ./mountpoints.nix
    ./security.nix
    ./services.nix
    ./users.nix
  ];

  ## Bootloader
  boot.extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
  boot.kernelPackages = pkgs.linuxPackages;
  boot.kernelModules = [ "fuse" "v4l2loopback" ];
  boot.kernelParams = [ "v4l2loopback.devices=1" "user_allow_other" ];
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/nvme0n1";
  boot.loader.grub.useOSProber = true;

  ## Networking
  networking.wireguard.enable = true;
  networking.hostName = "nixos";
  # networking.wireless.enable = true;
  networking.networkmanager.enable = true;
  networking.resolvconf.enable = true;
  networking.firewall.allowedTCPPorts = [ 8001 8080 ];
  # networking.firewall.allowedUDPPorts = [];
  networking.wireguard = {
    interfaces = {
      wg0 = {
        ips = [ "x.x.x.x/24" ];
        privateKeyFile = "REDACTED";

        peers = [
          {
            publicKey = "U0zA9kRwt8MBRVC8uXhj7b8+gB1qCd9yR79WUKhI3CY=";
            allowedIPs = [ "x.x.x.x/32" ];
            endpoint =  "x.x.x.x:51820";
            persistentKeepalive = 25;
          }
        ];
      };
    };
  };

  ## Localization
  time.timeZone = "Europe/Madrid";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_ES.UTF-8";
    LC_IDENTIFICATION = "es_ES.UTF-8";
    LC_MEASUREMENT = "es_ES.UTF-8";
    LC_MONETARY = "es_ES.UTF-8";
    LC_NAME = "es_ES.UTF-8";
    LC_NUMERIC = "es_ES.UTF-8";
    LC_PAPER = "es_ES.UTF-8";
    LC_TELEPHONE = "es_ES.UTF-8";
    LC_TIME = "en_DK.UTF-8";
  };
  virtualisation.waydroid.enable = true;

  nixpkgs.overlays = [
    (final: prev: {
      ## nixos-unstable (https://nixos.org/channels/nixos-unstable)
      unstable = import <nixos-unstable> {
        system = prev.system;
        config = prev.config;
      };
      ## nixos-25.11 (https://nixos.org/channels/nixos-25.11)
      popcorn = import <nixos-25.11> {
        system = prev.system;
        config = prev.config;
      };
      ## nixos-26.05 (https://nixos.org/channels/nixos-26.05)
      icecream = import <nixos-26.05> {
        system = prev.system;
        config = prev.config;
      };

    })
  ];

  system.stateVersion = "24.11";
}

