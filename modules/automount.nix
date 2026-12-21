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
}
