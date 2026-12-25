{ pkgs, ... }:

{
  services = {
    udisks2.enable = true;
    gvfs.enable = true;

    udev.extraRules = ''
      ENV{ID_FS_USAGE}=="filesystem", ENV{UDISKS_FILESYSTEM_SHARED}="1"
    '';
  };

  systemd.user.services.automount-drives = {
    restartIfChanged = false;
    after = [ "graphical-session.target" ];
    wantedBy = [ "default.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = [
        "${pkgs.udisks2}/bin/udisksctl mount -b /dev/disk/by-uuid/CCAE6DAFAE6D92AE"
        "${pkgs.udisks2}/bin/udisksctl mount -b /dev/disk/by-uuid/b628709e-30db-40a6-9c32-8ba8873923e4"
      ];
    };
  };

  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if ((action.id == "org.freedesktop.udisks2.filesystem-mount-system" ||
           action.id == "org.freedesktop.udisks2.filesystem-mount") &&
          subject.isInGroup("wheel")) {
        return polkit.Result.YES;
      }
    });
  '';
  systemd.tmpfiles.rules = [
    "d /media 0755 root root -"
  ];

  environment.systemPackages = with pkgs; [
    rsync

    (writeShellScriptBin "sync-music" ''
      SRC="/media/Music/"
      DEST="/media/IPOD/Music/"

      if [ ! -d "$DEST" ]; then
        echo "Device not mounted at $DEST"
        exit 1
      fi

      echo "Syncing music to device..."
      rsync -rtvu --delete \
        --modify-window=1 \
        --no-perms --no-owner --no-group \
        --exclude="System Volume Information" \
        --exclude=".rockbox" \
        --exclude="OSTs/" \
        --exclude=".player_exclude/" \
        "$SRC" "$DEST"

      sync
      echo "Done! Safe to unmount."
    '')

    (writeShellScriptBin "rename-covers" ''
      # rename-covers.sh — rename every .jpg anywhere inside a directory tree to cover.jpg
      #
      # Usage:
      #   ./rename-covers.sh [directory] [-n]
      #
      #   directory   folder to search (all subdirectories, any depth)   (default: current dir)
      #   -n, --dry   preview only, change nothing
      
      set -euo pipefail
      
      BASE="."
      DRY_RUN=0
      
      for arg in "$@"; do
          case "$arg" in
              -n|--dry-run) DRY_RUN=1 ;;
              -h|--help)    echo "usage: $0 [-n] [directory]"; exit 0 ;;
              *)            BASE="$arg" ;;
          esac
      done
      
      [[ -d "$BASE" ]] || { echo "error: '$BASE' is not a directory" >&2; exit 1; }
      
      # -type f  : regular files only (skips directories, symlinks, sockets)
      # no -maxdepth : recurse into all subdirectories
      # -iname    : matches .jpg, .JPG, .jPg, ...
      find "$BASE" -type f -iname '*.jpg' -print0 |
      while IFS= read -r -d $'\0' file; do
      
          dir="$(dirname -- "$file")"
          target="$dir/cover.jpg"
      
          # Already correct — skip
          if [[ "$(basename -- "$file")" == "cover.jpg" ]]; then
              continue
          fi
      
          # cover.jpg already exists in this folder → use cover_1.jpg, cover_2.jpg, ...
          if [[ -e "$target" ]]; then
              n=1
              while [[ -e "$dir/cover_$n.jpg" ]]; do
                  n=$((n + 1))
              done
              target="$dir/cover_$n.jpg"
              echo "warn: $(basename -- "$file") -> cover.jpg taken, using $(basename -- "$target")"
          fi
      
          if (( DRY_RUN )); then
              echo "would rename: $file -> $target"
          else
              mv -- "$file" "$target"
              echo "renamed: $file -> $target"
          fi
      done
    '')

    (writeShellScriptBin "delete-question-marks" ''
      find /media/Music -depth -name '*[?:*"<>|]*' -execdir bash -c '
        for f; do mv -v -- "$f" "''${f//[?:*\"<>|]/}"; done
      ' _ {} +
    '')
  ];
}
