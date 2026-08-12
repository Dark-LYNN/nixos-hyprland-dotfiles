{ pkgs, lib, ...}:

{
  ## Weekly updates
  system.autoUpgrade = {
    enable = true;
    dates = "weekly";
    flags = [ "--upgrade" ];
  };

  ## Daily garbage collection
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 10d";
  };

  nix.settings = {
    auto-optimise-store = true;
  };
}
