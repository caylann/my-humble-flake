{
  config,
  pkgs,
  user,
  ...
}:

{
  xdg = {
    enable = true;

    userDirs = {
      enable = true;
      createDirectories = true;

      desktop = null;
      publicShare = null;
      templates = null;
    };

    mimeApps = {
      enable = true;
      defaultApplications = {
        "application/pdf" = [ "org.kde.okular.desktop" ];
      };
    };

    portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      config = {
        common = {
          default = [ "gtk" ];
        };
      };
    };

    terminal-exec = {
      enable = true;
      settings = {
        default = [ "Alacritty.desktop" ];
      };
    };

    configFile = {
      "nvim".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/nvim";

      "alacritty".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/alacritty";

      "fastfetch".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/fastfetch";

      "rofi".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/rofi";

      "dunst".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/dunst";

      "flameshot".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/flameshot";

      "picom".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/picom";

      "polybar".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/polybar";

      "tridactyl".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/tridactyl";

      "tmux".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/tmux";

      "nnn".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/nnn";
    };
  };
}
