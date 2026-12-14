{ pkgs, user, ... }:

{
  networking = {
    networkmanager = {
      enable = true;
      dns = "none";
    };

    hostName = "nixie";
    nameservers = [ "127.0.0.1" ];
    dhcpcd.extraConfig = "nohook resolv.conf";

    wg-quick.interfaces.warp = {
      type = "amneziawg";
      configFile = "/home/${user}/warp.conf";
      autostart = true;
    };
  };

  services.dnscrypt-proxy = {
    enable = true;
    settings = {
      server_names = [ "cloudflare" "google" "quad9-doh-ip4-port443-nofilter" ];
      listen_addresses = [ "127.0.0.1:53" ];
    };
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
