# Минимальная система с рисом. Своё железо (hardware-configuration.nix)
# подставь вместо заглушек ниже.
{
  boot.loader.systemd-boot.enable = true;
  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };

  nixpkgs.config.allowUnfree = true;
  networking.networkmanager.enable = true;

  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" ];
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "pre-hm";
    users.user = {
      imports = [ ../home ];
      rice.display.scale = 1.25;
      home.stateVersion = "26.05";
    };
  };

  system.stateVersion = "26.05";
}
