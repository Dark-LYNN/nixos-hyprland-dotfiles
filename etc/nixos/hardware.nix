{ config, pkgs, ... }:

{
  
  ## ─────────────────────────────────────────────────────────────
  ## System Settings
  ## ─────────────────────────────────────────────────────────────
  systemd.services.v4l2loopback = {
    description = "Load v4l2loopback module"; # name for the service
    wantedBy = [ "multi-user.target" ];       # Ensure service starts after system boot
    serviceConfig.execStart = "modprobe v4l2loopback devices=1"; # Load v4l2loopback module to create a virtual webcam device
  };

  ## ─────────────────────────────────────────────────────────────
  ## virtualization
  ## ─────────────────────────────────────────────────────────────
  virtualisation = {
    waydroid = {
      enable = true;                      ## Enable Waydroid Android container
      package = pkgs.waydroid-nftables;   ## Use nftables backend for network routing
    };
    docker = {
      enable = true;                      ## Enable Docker container service
      package = pkgs.docker_29;           ## Pin to Docker engine version 29
    };
  };

  ## ─────────────────────────────────────────────────────────────
  ## Hardware settings
  ## ─────────────────────────────────────────────────────────────
  ## (Yes i have a NVIDIA gpu, it was bought before i used linux don't hate.)

  ## NVIDIA Driver Configuration (for NVIDIA graphics cards)
  hardware.nvidia-container-toolkit.enable = true;
  hardware.nvidia = {
    modesetting.enable = true;      # Enable modesetting for NVIDIA driver
    nvidiaSettings = true;          # Ensure NVIDIA settings are available
    open = true;                    # Allows open-source NVIDIA drivers
    powerManagement.enable = false; # Disables power management for the GPU
    package = config.boot.kernelPackages.nvidiaPackages.stable; # Selects a stable version of the NVIDIA driver package for compatibility.
  };

  ## ─────────────────────────────────────────────────────────────
  ## Graphics Configuration
  ## ─────────────────────────────────────────────────────────────
  hardware.graphics = {
    enable = true;      # Ensure the graphics subsystem is enabled.
    enable32Bit = true; # Enable 32-bit graphics support.
  };

  ## ─────────────────────────────────────────────────────────────
  ## Bluetooth Configuration
  ## ─────────────────────────────────────────────────────────────
  hardware.bluetooth.enable = true;      # Enables Bluetooth support
  hardware.bluetooth.powerOnBoot = true; # Start Bluetooth on startup
  hardware.bluetooth.settings = {
    General = {
      Experimental = true;              # Enable OBEX file transfer support
    };
    Policy = {
      AutoEnable = true;                # Auto-enable Bluetooth
    };
  };

  systemd.user.services.obex = {
    wantedBy = [ "default.target" ];    ## Start service automatically on user login
    after = [ "bluetooth.target" ];     ## Delay start until Bluetooth service is active
    serviceConfig = {
      ExecStart = [
        ""                              ## Clear original binary command override
        "${pkgs.bluez}/libexec/bluetooth/obexd --root /home/lynnux/Downloads"
                                        ## Start OBEX daemon & set Bluetooth file transfer folder
      ];
    };
  };

  ## ─────────────────────────────────────────────────────────────
  ## Software
  ## ─────────────────────────────────────────────────────────────
  hardware.ckb-next.enable = true;       # Enable ckb-next (Corsair Peripherals)
}
