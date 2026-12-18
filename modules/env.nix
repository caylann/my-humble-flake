{ pkgs, user, ... }:

{
  nixpkgs.config.allowUnfree = false;

  environment = {
    etc."amnezia/amneziawg/warp.conf".source = "/home/${user}/warp.conf";

    pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
    ];

    systemPackages = with pkgs; [
      amneziawg-tools
      linuxPackages.amneziawg
      gcc
      gdb
      fpc
      nasm
    ];

    defaultPackages = [ ];
  };
}
