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
    # real path, not ~/Apps/starmod: flake `path:` refs refuse symlinked dirs
    (builtins.getFlake "path:/mnt/shared/Home/Apps/starmod").nixosModules.default
  ];

  ## Bootloader
  boot.extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
  boot.kernelPackages = pkgs.linuxPackages;
  boot.kernelModules = [ "fuse" "v4l2loopback" ];
  boot.kernelParams = [ "v4l2loopback.devices=1" "user_allow_other" ];
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/nvme0n1";
  boot.loader.grub.useOSProber = true;

  ## Nix
  ## Required by the ~/Apps/starmod flake import below (let users have this in
  ## ~/.config/nix/nix.conf, but system evaluation runs as root).
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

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

  ## starmod ~ split-tunnel WireGuard used only by Waydroid (see ~/Apps/starmod)
  services.starmod.enable = true;
  ## Stay disconnected at boot; start manually with:
  ##   sudo systemctl start wg-quick-starmod.service
  services.starmod.autostart = false;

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
  i18n.extraLocales = [
    "ja_JP.UTF-8/UTF-8"
  ];
  virtualisation.waydroid.enable = true;

  fonts = {
    fontconfig = {
      enable = true;                                ## Enable system font discovery and configuration (fontconfig)
      defaultFonts = {
        sansSerif = [ "DejaVu Sans" "Noto Sans" ];  ## Fallback order for sans-serif fonts
        monospace = [ "DejaVu Sans Mono" ];         ## Fallback font for terminal and code editors
      };
    };
    fontDir.enable = true;                          ## Symlink system fonts into /run/current-system/sw/share/X11/fonts
    packages = with pkgs; [
      adwaita-fonts                                 ## GNOME standard interface fonts
      noto-fonts                                    ## Google's universal font collection
      dejavu_fonts                                  ## Clean, highly legible sans/mono font family
      cantarell-fonts                               ## Default GNOME humanistic sans-serif font
    ];
  };

  nixpkgs.overlays = [
    (final: prev: {
      ## nixos-unstable (https://nixos.org/channels/nixos-unstable)
      unstable = import <nixos-unstable> {
        system = prev.stdenv.hostPlatform.system;
        config = { allowUnfree = true; cudaSupport = false; };
      };
      ## nixos-24.11 (https://nixos.org/channels/nixos-24.11)
      baklava = import <nixos-24.11> {
        system = prev.stdenv.hostPlatform.system;
        config = { allowUnfree = true; };
      };
      ## nixos-25.11 (https://nixos.org/channels/nixos-25.11)
      popcorn = import <nixos-25.11> {
        system = prev.stdenv.hostPlatform.system;
        config = { allowUnfree = true; };
      };
      ## nixos-26.11 (https://nixos.org/channels/nixos-26.11)
      icecream = import <nixos-26.11> {
        system = prev.stdenv.hostPlatform.system;
        config = { allowUnfree = true; };
      };

      qbittorrent = prev.qbittorrent.override {
        qt6 = final.popcorn.qt6;
      };

      ckb-next = prev.ckb-next.overrideAttrs (old: {
        cmakeFlags = (old.cmakeFlags or []) ++ [ "-DUSE_DBUS_MENU=0" ];
      });
    })
  ];

  system.stateVersion = "24.11";
}

