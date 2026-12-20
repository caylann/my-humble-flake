{ pkgs, ... }:

{
  boot = {
    kernelPackages = pkgs.linuxPackages;
    # kernelModules = [ "kvm-amd" ];

    kernelParams = [ "video=1920x1080@60" ];

    loader = {
      systemd-boot = {
        enable = true;
        consoleMode = "max";
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
