{ config, pkgs, user, ... }:

{
  networking = {
    networkmanager = {
      enable = true;
    };

    hostName = "nixie";

    wg-quick.interfaces.warp = {
      type = "amneziawg";
      configFile = "/home/${user}/warp.conf";
      autostart = true;
    };
  };

  services.resolved.enable = true;

  boot.extraModulePackages = with config.boot.kernelPackages; [ amneziawg ];
  environment = { 
    etc."amnezia/amneziawg/warp.conf".source = "/home/${user}/warp.conf";
    systemPackages = with pkgs; [
      amneziawg-tools
      linuxPackages_latest.amneziawg
    ];
  };
}
