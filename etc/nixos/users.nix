{ config, pkgs, ... }:

{
  ## ─────────────────────────────────────────────────────────────
  ## User Settings
  ## ─────────────────────────────────────────────────────────────
  environment.sessionVariables = {
    XDG_DATA_DIRS = [
      "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
      "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    ];
  };

  ## Create user called 'lynnux'
  users.users.lynnux = {
    isNormalUser = true;      ## A none-root user.
    shell = pkgs.zsh;         ## Use Zsh as the default shell for this user.
    description = "Lynnux";   ## Description of user.
    extraGroups = [ "networkmanager" "wheel" "storage" "plugdev" "docker" "input"]; # Add user to specified groups
    group = "lynnux";         ## Primary group of the user
    packages = with pkgs; [
      ## nixos (https://nixos.org/channels/nixos-24.11)
      neovim                 ## Terminal-based code editor
      rofimoji               ## Emoji picker
      zoxide                 ## Directory jumper
      fzf                    ## Fuzzy finder CLI
      dotnet-sdk             ## .NET SDK for development
      nodejs_24              ## NodeJS runtime
      pnpm_10                ## NodeJS package manager
      filebrowser            ## Web-based file manager
      ffmpegthumbnailer      ## Generate video thumbnails
      simple-mtpfs           ## MTP file system mounting
      libmtp                 ## Media Transfer Protocol library
      jmtpfs                 ## MTP mounting CLI
      p7zip                  ## 7zip compression CLI
      yt-dlp                 ## YouTube downloader
      sshfs                  ## Mount remote filesystems via SSH
      exiftool               ## Metadata editing for images/videos
      snixembed              ## Embed stuff (unclear, probably user utility)
      zathura                ## PDF viewer
      unrar-wrapper          ## Extract RAR archives
      zenity                 ## GUI dialogs
      tinyxxd                ## Binary to hex CLI
      adwaita-icon-theme     ## Icon theme
      obs-studio             ## Video Recording
      vesktop                ## Discord client
      vscodium               ## VSCode (FOSS build)
      brave                  ## Chromium-based browser
      viu                    ## CLI image viewer
      protontricks           ## Proton wrapper for Winetricks
      winetricks             ## Wine helper
      wine64                 ## Run Windows apps 64-bit
      wine                   ## Run Windows apps
      cabextract             ## Extract CAB archives
      loupe                  ## Image viewer
      papirus-icon-theme     ## Icon theme
      appimage-run           ## Run .appimage apps
      obs-cmd                ## OBS CLI
      grimblast              ## Screenshot utility
      nautilus               ## File manager GUI
      fastfetch              ## System info CLI
      docker                 ## Container runtime
      docker-compose         ## Compose orchestration
      ffmpeg                 ## Video/audio encoding
      firefox                ## None chromium Browser
      font-manager           ## Font GUI management
      gimp                   ## Image editor
      git                    ## Version control
      glow                   ## Markdown preview CLI
      gnome-disk-utility     ## Disk management GUI
      gnome-keyring          ## Secret storage
      mediainfo              ## Media info CLI
      mpv                    ## Video player
      pavucontrol            ## Volume Control Tool
      android-tools          ## CLI utils for Android development
      obsidian               ## Markdown Notes Tool
      mangohud               ## performance overlay tool
      scrcpy                 ## Android screen mirroring tool
      kdePackages.qt6ct      ## Qt6 Configuration Tool
      libsForQt5.qt5ct       ## Qt5 Configuration Tool
      qbittorrent            ## Torrenting
      swaybg                 ## wallpaper utility for Wayland
      webcamoid              ## cross-platform webcam suite
      wl-clipboard           ## CLI clipboard tools for Wayland
      wireguard-tools        ## WireGuard configuration and management tools
      ueberzugpp             ## Display images in terminal replacement for ueberzug
      file                   ## Program that shows the type of files
      qdirstat               ## Datastorage manager and info
      yacreader              ## comic book reader
      python312              ## Pyton 3.12
      python312Packages.playwright ## Pyton 3.12 Playwright package
      playwright-driver.browsers   ## Playwright package driver for browser
      yad                    ## GUI dialog tool for shell scripts
      qpdf                   ## C++ library of PDF editor/viewer
      davfs2                 ## WebDAV mounting
      webdav                 ## Host WebDAV server
      rclone                 ## CLI to connect cloud storage
      desktop-file-utils     ## .desktop files utils
      godot                  ## Godot Game Engine
      umu-launcher           ## Automated Wine launcher

      ## Baklava (24.11)
      baklava.nerdfonts      ## Powerline fonts

      ## Popcorn (25.11)
      popcorn.chatbox        ## AI Client Application
      popcorn.uv             ## Python package installer and resolver
      popcorn.bottles        ## wineprefix manager
      popcorn.ruffle         ## Adobe Flash Player emulator
      popcorn.assetripper    ## Unity AssetRipper

      ## icecream (26.05)
      icecream.tor-browser
      icecream.wl-clicker    ## Wayland autoclicker
      
      ## Unstable apps
      unstable.qui               ## interface for qBittorrent
      unstable.dbeaver-bin       ## Database manager GUI
      unstable.ytmdesktop        ## YouTube Music Desktop App
      unstable.antigravity-ide   ## AI VSCode based IDE
      unstable.yazi              ## CLI file manager
      unstable.opencode          ## OpenSource Ai 
      unstable.ollama-vulkan     ## Local AI
    ];
  };

  services.gvfs.enable = true;  ## Enable Virtual Filesystems

  programs.yazi.enable = true;  ## Enable yazi
  programs.thunar = {
    enable = true;              ## Enable Thunar
    plugins = with pkgs; [
      thunar-archive-plugin     ## providing file context menus for archives in Thunar
      thunar-volman             ## automatic management drives and media in Thunar
    ];
  };

  ## ─────────────────────────────────────────────────────────────
  ## Group Settings
  ## ─────────────────────────────────────────────────────────────
  ## Create group called 'lynnux'
  users.groups.lynnux = {
    gid = 1000;   ## The GID of the 'lynnux' group
  };
  users.groups.davfs2.members = [ "lynnux" ];
}
