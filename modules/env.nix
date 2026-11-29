{ pkgs, user, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment = {
    etc."amnezia/amneziawg/warp.conf".source = "/home/${user}/warp.conf";

    pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
    ];

    systemPackages = with pkgs; [
      amneziawg-tools
      gcc
      linuxPackages.amneziawg
      virt-viewer
    ];

    defaultPackages = [ ];
  };
}
