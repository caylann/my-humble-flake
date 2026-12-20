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

    desktopEntries."org.telegram.desktop" = {
      name = "Telegram Desktop";
      genericName = "Messaging";
      exec = "Telegram -- %u";
      icon = "telegram";
      terminal = false;
      type = "Application";
      categories = [ "Chat" "Network" "InstantMessaging" ];
      mimeType = [ "x-scheme-handler/tg" ];
    };

    desktopEntries."org.kde.kid3-qt" = {
      name = "Kid3-qt";
      genericName = "Audio Tagger";
      exec = "kid3-qt /media/Music";
      icon = "kid3-qt";
      terminal = false;
      categories = [ "AudioVideo" "Audio" "AudioVideoEditing" ];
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
