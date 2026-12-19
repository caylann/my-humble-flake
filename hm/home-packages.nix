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
    nnn
    rofi-unwrapped
    tmux

    # CLI utils
    fastfetch
    fzf
    htop
    ncdu
    nix-tree
    ntfs3g
    nvtopPackages.amd
    pfetch
    rockbox-utility
    ripgrep
    unzip
    wget
    xclip 
    zip

  ];
}
