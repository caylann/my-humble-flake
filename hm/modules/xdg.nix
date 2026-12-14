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

      "ranger".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/ranger";

      "polybar".source = config.lib.file.mkOutOfStoreSymlink "/home/${user}/nixos/dotfiles/polybar";
    };

    dataFile = {
      "applications/rofi.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Rofi
        NoDisplay=true
      '';
      "applications/rofi-theme-selector.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Rofi Theme Selector
        NoDisplay=true
      '';
      "applications/math.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=LibreOffice Math
        NoDisplay=true
      '';
      "applications/base.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=LibreOffice Base
        NoDisplay=true
      '';
      "applications/draw.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=LibreOffice Draw
        NoDisplay=true
      '';
      "applications/impress.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=LibreOffice Impress
        NoDisplay=true
      '';
      "applications/writer.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=LibreOffice Writer
        NoDisplay=true
      '';
      "applications/calc.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=LibreOffice Calc
        NoDisplay=true
      '';
      "applications/qt5ct.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Qt5 Settings
        NoDisplay=true
      '';
      "applications/qt6ct.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Qt6 Settings
        NoDisplay=true
      '';
      "applications/kvantummanager.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Kvantum Manager
        NoDisplay=true
      '';
      "applications/nvim.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Neovim wrapper
        NoDisplay=true
      '';
      "applications/thunar-bulk-rename.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Bulk Rename
        NoDisplay=true
      '';
      "applications/thunar-settings.desktop".text = ''
        [Desktop Entry]
        Type=Application
        Name=Thunar Preferences
        NoDisplay=true
      '';
 
    };
  };
}
