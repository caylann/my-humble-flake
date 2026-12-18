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
    telegram-desktop

    # Software I use
    alacritty
    cmus
    flameshot
    neovim
    ranger
    rofi-unwrapped

    # CLI utils
    fastfetch
    fzf
    htop
    ncdu
    ntfs3g
    nvtopPackages.amd
    pfetch
    rockbox-utility
    ripgrep
    ueberzugpp
    unzip
    wget
    xclip 
    zip

  ];
}
