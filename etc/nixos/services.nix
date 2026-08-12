{ config, pkgs, import, ... }:

{
  ## ─────────────────────────────────────────────────────────────
  ## XDG Settings
  ## ─────────────────────────────────────────────────────────────
  xdg.portal = {
    enable = true;
    config = {
      common.default = "hyprland";
      hyprland = {
        default = "wlr";
      };
    };
    extraPortals = [
      pkgs.xdg-desktop-portal-wlr
      pkgs.xdg-desktop-portal-hyprland
      pkgs.xdg-desktop-portal-gtk
    ];
    configPackages = [ pkgs.hyprland ];
  };

  ## ─────────────────────────────────────────────────────────────
  ## Xserver Settings
  ## ─────────────────────────────────────────────────────────────
  services.xserver = {
    enable = true;                            ## Enable Xserver
    desktopManager.plasma5.enable = false;    ## Disable Plasma5 desktop environment
    videoDrivers = [ "nvidia" ];              ## Use NVIDIA proprietary drivers
    xkb = {
      layout = "us";                          ## Set the keyboard layout to US
      variant = "";                           ## No variant (US English without variations)
    };
  };

  ## ─────────────────────────────────────────────────────────────
  ## Enabled Services
  ## ─────────────────────────────────────────────────────────────
  ## services.waydroid.enable = true;		## Enable Waydroid
  services.davfs2.enable = true;
  services.flatpak.enable = true;               ## Enable Flatpak
  services.displayManager.sddm.enable = true;   ## Enable displayManger SDDM
  services.udisks2.enable = true;  ## Allows the system to automatically manage and mount disks.
  services.blueman.enable = true;  ## Enable Blueman for Bluetooth management.
  services.dbus.enable = true;     ## Enable the D-Bus message bus (communication between services)
  services.dbus.packages = [ pkgs.gsettings-desktop-schemas ];
  services.gvfs.enable = true;     ## Allow integration with GVFS (helps with file management)
  services.tumbler.enable = true; ## Allowe tumbler intergration
  services.greetd = {
    enable = true;                 ## Enable greetd
    settings = {
      default_session = {
        command = "Hyprland";      ## Launch Hyprland.
        user = "lynnux";           ## The user to log in as.
      };
    };
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  ## ─────────────────────────────────────────────────────────────
  ## Enabled Settings
  ## ─────────────────────────────────────────────────────────────
  programs.steam.enable = true;    ## Enable Steam
  programs.fuse.userAllowOther = true;
  programs.steam.gamescopeSession.enable = true; # Enables Steam in a gamescope Wayland session for better fullscreen
  programs.hyprland.enable = true; ## Enable Hyprland
  programs.seahorse.enable = true; ## Enable Seahorse
  programs.xwayland.enable = true; ## Enable XWayland
  programs.dconf.enable = true;
  programs.zsh = {
    enable = true;              ## Enable Zsh as the default shell
    ohMyZsh = {
      enable = true;            ## Enable Oh-My-Zsh
      theme = "agnoster";       ## Use agnoster theme for Zsh
      plugins = [ "git" "z" ];  ## Enable plugins for Git and 'z' (for auto-navigation to frequently used directories)
    };
  };

  ## ─────────────────────────────────────────────────────────────
  ## programs
  ## ─────────────────────────────────────────────────────────────
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    bzip2         ## data compression program
    stdenv.cc.cc  ## Real GCC (underlying the cc-wrapper), provides libstdc++ & libgcc to nix-ld binaries
    zlib          ## Lossless data-compression lib
    fuse3         ## lib to allow filesystems in user space
    icu           ## Unicode and globalization support library
    nss           ## libraries for security-enabled client and server applications
    openssl       ## Cryptographic library for SSL and TLS
    curl          ## file transfering over URL

    glib          ## C library buildings blocks
    gtk3          ## GUI toolkit
    cairo         ## 2D graphics library
    pango         ## Lib for rendering text
    fontconfig    ## font customization and configuration
    freetype      ## Font rendering engine
    gdk-pixbuf    ## image loading and manipulation
    harfbuzz      ## OpenType text shaping engine
    atk           ## Interface protocol definitions and daemon for D-Bus

    libGL         ## Vendor-Neutral Dispatch library

    xorg.libX11       ## Core X11 protocol client library
    xorg.libXext      ## library for common extensions to the X11
    xorg.libXcursor   ## X11 Cursor management
    xorg.libXinerama  ## Xinerama extension to X11
    xorg.libXrandr    ## RandR extension library
    xorg.libXi        ## X Input Extension
    xorg.libXrender   ## Render Extension to the X11
  ];
}