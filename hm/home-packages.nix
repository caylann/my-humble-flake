{ pkgs, ... }:

{
  home.packages = with pkgs; [

    # Desktop apps
    gthumb
    kdePackages.okular
    libreoffice
    mpv
    obsidian
    obs-studio
    qalculate-gtk
    telegram-desktop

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
    pfetch
    ripgrep
    ueberzugpp
    unzip
    wget
    xsel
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
