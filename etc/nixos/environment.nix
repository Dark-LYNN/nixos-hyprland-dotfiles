{ config, pkgs, ... }:


## ─────────────────────────────────────────────────────────────
## Installed Packages
## ─────────────────────────────────────────────────────────────

## Import unstable versions, use "unstable.<package>" to import an unstable package.
## See https://search.nixos.org for packages
{
  ## Allow unfree packages being installed.
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = ["electron-33.4.11"];

  environment.pathsToLink = [ "/share/gsettings-schemas" ];

  ## Packages ~ Installs on "nix-rebuild"
  environment.systemPackages = with pkgs; [
    hyprland                    # Tiling Window Manager
    waybar                      # Status Bar for Hyprland/Sway
    wofi                        # Application Launcher for Wayland
    gamescope                   # Game Window Management / Scaling
    gamemode                    # Game performance optimization
    vulkan-tools                # Vulkan utilities & drivers
    libpulseaudio               # Sound server library
    pulseaudio                  # Sound Server
    libxcrypt-legacy            # Legacy crypt library
    libnotify                   # Desktop notifications
    polkit                      # Authentication agent
    networkmanager_dmenu        # GUI Network Manager
    udisks2                     # Storage Manager
    gvfs                        # Virtual File Manager
    xdg-desktop-portal          # Portal frontend for sandboxed apps
    xdg-desktop-portal-gtk      # GTK frontend
    xdg-desktop-portal-hyprland # Hyprland-specific portal
    blueman                     # Bluetooth GUI
    bluez                       # Bluetooth Manager
    bluez-tools                 # Bluetooth Tools
    brightnessctl               # Brightness Manager
    ckb-next                    # Corsair device support
    fuse                        # Userspace filesystem interface
    ntfs3g                      # NTFS filesystem support
    usbutils                    # USB CLI utilities
    v4l-utils                   # Video4Linux utilities (webcams etc)
    gsettings-desktop-schemas   # GSettings schemas
    glib                        # GSettings backend library
    dconf                       # GSettings Backend
    greetd.tuigreet             # Login Manager
    pamixer                     # Audio CLI volume control
    playerctl                   # Media control CLI
    jq                          # JSON CLI processor
    killall                     # Kill processes CLI
    lsof                        # List open files
    tree                        # File tree CLI
    wget                        # Download files CLI
    curl                        # Download / transfer files CLI
    openssl                     # SSL library
    gcc                         # C Compiler
    ruby_3_2                    # Ruby interpreter
    go                          # Go language
    openjdk17                   # Java 17
    temurin-bin-8               # Java 8
    zsh                         # ZSH shell
    kitty                       # Terminal Emulator
    dunst                       # Notification Manager
    direnv                      # Directory custom environments
    nix-direnv                  # Nix environment loader for direnv    
  ];
    
  ## ─────────────────────────────────────────────────────────────
  ## Environment Variables
  ## ─────────────────────────────────────────────────────────────

  ## Extra environment variables for Wayland and NVIDIA compatibility.
  environment.variables = {
    WLR_NO_HARDWARE_CURSORS = "1";        ## Fixes invisible/missing cursor
    LIBVA_DRIVER_NAME = "nvidia";         ## Forces VA-API to use the NVIDIA backend
    __GLX_VENDOR_LIBRARY_NAME = "nvidia"; ## Tells GLX to use the NVIDIA vendor library
    XDG_SESSION_TYPE = "wayland";         ## Tells XDG software we are using wayland
    BROWSER = "brave";                    ## Use Brave as default browser
    DEFAULT_BROWSER = "brave";            ## Use Brave as default browser
  };

  ## Enable gamemode used by some apps/games.
  programs.gamemode.enable = true;

  ## ─────────────────────────────────────────────────────────────
  ## Fonts
  ## ─────────────────────────────────────────────────────────────
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-emoji
    font-awesome
  ];
}
