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

  services.zapret-discord-youtube = {
    enable = true;
    configName = "general (ALT4)";
    testTools.enable = true;

    # Game Filter: "null" (отключен), "all" (TCP+UDP), "tcp" (только TCP), "udp" (только UDP)
    gameFilter = "null";  # или "all", "tcp", "udp"

    youtubeWs = "ws-disorder2";

    # IPv6 в zapret: true, если у провайдера есть IPv6 и без него обход не работает
    ipv6 = false;

    # Добавляем домены в list-exclude-user.txt (исключения)
    listExclude = [ "ubisoft.com" "origin.com" ];

    # Добавляем IP адреса в ipset-all.txt
    ipsetAll = [ "192.168.1.0/24" "10.0.0.1" ];

    # Добавляем IP адреса в ipset-exclude-user.txt (исключения)
    ipsetExclude = [ "203.0.113.0/24" ];
  };
}
