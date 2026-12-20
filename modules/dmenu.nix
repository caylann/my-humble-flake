{ pkgs, ... }:

let
  myDmenu = pkgs.dmenu.overrideAttrs (_: {
    src = ../dotfiles/dmenu;
  });
in
{
  environment.systemPackages = with pkgs; [
    myDmenu

    (writeShellApplication {
      name = "dmenu-power";
      runtimeInputs = [ myDmenu systemd ];
      text = ''
        choice=$(printf "Suspend\nReboot\nShutdown" | dmenu -i -p "Power:")

        case "$choice" in
          Suspend) systemctl suspend ;;
          Reboot) systemctl reboot ;;
          Shutdown) systemctl poweroff ;;
        esac
      '';
    })
  ];
}
