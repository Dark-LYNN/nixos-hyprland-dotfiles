{ config, pkgs, ... }:

{
  ## ─────────────────────────────────────────────────────────────
  ## User Settings
  ## ─────────────────────────────────────────────────────────────
  environment.sessionVariables = {
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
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
      ## nixos (https://nixos.org/channels/nixos-26.11)
      ## clamscan wrapper: AppImages run via appimage-run (F95zone Library)
      ## call clamscan with two problems on NixOS:
      ##   a) their bundled LD_LIBRARY_PATH overrides the Nix store paths
      ##      baked into the binary and kills it at loader time
      ##      (libcom_err.so.2 missing, exit 127);
      ##   b) the appimage-run bubblewrap sandbox hides /etc, so clamscan
      ##      can't discover its database dir via /etc/clamav and cl_load()
      ##      fails (exit 2). /var is bind-mounted in the sandbox, so pass
      ##      the DB dir explicitly.
      ## Both are shown by the app as "its virus list may be missing".
      ## hiPrio makes this win the bin/clamscan collision with clamav below.
      (lib.hiPrio (writeShellScriptBin "clamscan" ''
        exec env -u LD_LIBRARY_PATH -u LD_PRELOAD \
          ${clamav}/bin/clamscan --database=/var/lib/clamav "$@"
      ''))
      clamav                 ## Clam antivirus
      neovim                 ## Terminal-based code editor
      rofimoji               ## Emoji picker
      zoxide                 ## Directory jumper
      fzf                    ## Fuzzy finder CLI
      dotnet-sdk             ## .NET SDK for development
      nodejs_24              ## NodeJS runtime
      pnpm                  ## NodeJS package manager (12.9.0 in 26.11)
      filebrowser            ## Web-based file manager
      ffmpegthumbnailer      ## Generate video thumbnails
      ## simple-mtpfs & jmtpfs removed in 26.11 (unmaintained); jmtpfs pinned to popcorn below
      libmtp                 ## Media Transfer Protocol library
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
      vscodium               ## VSCode (FOSS build)
#     brave                  ## Chromium-based browser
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
      python314              ## Pyton 3.12
      python314Packages.playwright ## Pyton 3.12 Playwright package
      playwright-driver.browsers   ## Playwright package driver for browser
      yad                    ## GUI dialog tool for shell scripts
      qpdf                   ## C++ library of PDF editor/viewer
      davfs2                 ## WebDAV mounting
      webdav                 ## Host WebDAV server
      rclone                 ## CLI to connect cloud storage
      desktop-file-utils     ## .desktop files utils
      godot                  ## Godot Game Engine
      umu-launcher           ## Automated Wine launcher
      papirus-icon-theme     ## Icon theme
      webp-pixbuf-loader     ## WebP support
      poppler                ## PDF thumbnails
      ffmpegthumbnailer      ## Video thumbnails
      libgsf                 ## ODF / Office doc thumbnails
      dragon-drop
      cargo
      stdenv

      ## Baklava (24.11)
      baklava.nerdfonts      ## Powerline fonts

      ## Popcorn (25.11)
      popcorn.chatbox        ## AI Client Application
      popcorn.uv             ## Python package installer and resolver
      popcorn.bottles        ## wineprefix manager
      popcorn.ruffle         ## Adobe Flash Player emulator
      popcorn.assetripper    ## Unity AssetRipper
      popcorn.jmtpfs         ## MTP mounting CLI (removed in 26.11, unmaintained)
      popcorn.hexchat        ## IRC Application (removed in 26.11, unmaintained)

      ## icecream (26.11)
      icecream.tor-browser
      icecream.wl-clicker    ## Wayland autoclicker
      ## Local file sharing app; patch the desktop entry so launchers
      ## (wofi etc.) list it as "localsend" instead of "LocalSend".
      ## symlinkJoin avoids a local flutter rebuild: it symlinks the
      ## prebuilt package and only swaps in a patched .desktop file.
      (symlinkJoin {
        name = "localsend";
        paths = [ icecream.localsend ];
        postBuild = ''
          rm $out/share/applications/LocalSend.desktop
          cp --dereference ${icecream.localsend}/share/applications/LocalSend.desktop \
             $out/share/applications/localsend.desktop
          substituteInPlace $out/share/applications/localsend.desktop \
            --replace-fail "Name=LocalSend" "Name=localsend"
        '';
      })
      
      ## Unstable apps
      discord           ## Messaging app
      unstable.qui               ## interface for qBittorrent
      unstable.dbeaver-bin       ## Database manager GUI
      unstable.ytmdesktop        ## YouTube Music Desktop App
      unstable.antigravity-ide   ## AI VSCode based IDE
      unstable.yazi              ## CLI file manager 
      unstable.ollama-vulkan     ## Local AI
      ## Opencode for some doesn't always get the correct hash from NixPKGS so we manually add them here
      ## Is this perfect GOD NO, Does it work... yes. so im sorry if your seeing this but this is only way i could think of.
      (unstable.opencode.overrideAttrs (old: {
        node_modules = old.node_modules.overrideAttrs (oldNM: {
          outputHash = "sha256-6YbmA85jk5ag43cukmb+XNTEmxijyXZQ6SA8fFNa9Ks=";
        });
      }))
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
