{ pkgs, ... }:

let
  host-xdg-open = pkgs.writeShellScriptBin "xdg-open" ''
    export DBUS_SESSION_BUS_ADDRESS="$MAIN_DBUS_ADDRESS"
    exec ${pkgs.xdg-utils}/bin/xdg-open "$@"
  '';

  vesktop-tray = pkgs.symlinkJoin {
    name = "vesktop";
    paths = [ pkgs.vesktop ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/vesktop \
        --run 'export MAIN_DBUS_ADDRESS="$DBUS_SESSION_BUS_ADDRESS"' \
        --run 'export DBUS_SESSION_BUS_ADDRESS=$(${pkgs.dbus}/bin/dbus-daemon --session --fork --print-address)' \
        --run '${pkgs.snixembed}/bin/snixembed --fork' \
        --prefix PATH : "${host-xdg-open}/bin" \
        --set BROWSER "librewolf"
    '';
  };
in
{
  home.packages = [ vesktop-tray ];

  programs.vesktop = {
    enable = true;
    package = null;
    vencord.settings = {
      useQuickCss = true;
      enabledThemes = [ "stylix.theme.css" ];
      quickCss = ''
        *, *::before, *::after {
          border-radius: 0px !important;
        }

        foreignObject {
          mask: none !important;
        }
      '';
    };
  };
}
