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
}
