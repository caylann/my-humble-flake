{ pkgs, ... }:

{
  home.packages = with pkgs; [

    # Desktop apps
    imv
    kdePackages.okular
    kid3-qt
    libreoffice
    mpv
    obs-studio
    qalculate-gtk
    rockbox-utility
    telegram-desktop

    # Software I use
    alacritty
    cmus
    flameshot
    nnn
    rofi-unwrapped
    tmux

    # CLI utils
    fastfetch
    htop
    ncdu
    nix-tree
    ntfs3g
    nvtopPackages.amd
    pfetch
    ueberzugpp
    unzip
    wget
    xclip 
    zip

  ];
}
