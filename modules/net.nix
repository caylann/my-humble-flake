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
      autostart = false;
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

  services.zapret-discord-youtube = {
    enable = true;
    configName = "general (ALT4)";
    testTools.enable = true;

    gameFilter = "null";  # или "all", "tcp", "udp"
    youtubeWs = "ws-disorder2";
    ipv6 = false;
    listExclude = [ "ubisoft.com" "origin.com" ];
    ipsetAll = [ "192.168.1.0/24" "10.0.0.1" ];
    ipsetExclude = [ "203.0.113.0/24" ];
  };
}
