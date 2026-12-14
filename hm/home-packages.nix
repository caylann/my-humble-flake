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
    thunar

    # Software I use
    alacritty
    cmus
    flameshot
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
    yt-dlp
    zip

    # For Neovim
    neovim
    tree-sitter
    clang-tools
    lua-language-server
    stylua
    nil
    nixfmt
    statix

  ];
}
