{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    nerd-fonts.terminess-ttf
    noto-fonts
  ];

  stylix = {
    enable = true;
    polarity = "dark";
    targets.console.enable = false;

    base16Scheme = {
      scheme = "monochrome-blue";
      author = "caylann";

      base00 = "0f1011";
      base01 = "121518";
      base02 = "1f2429";
      base03 = "566370";
      base04 = "999ea0";
      base05 = "f5f5f5";
      base06 = "f7f8f7";
      base07 = "fbfbfb";
      base08 = "778899";
      base09 = "8899aa";
      base0A = "b4c3c8";
      base0B = "999ea0";
      base0C = "d1d5d8";
      base0D = "778899";
      base0E = "c0ccd8";
      base0F = "5e6d7c";
    };

    cursor = {
      name = "DMZ-Black";
      size = 24;
      package = pkgs.vanilla-dmz;
    };

    fonts = {
      monospace = {
        name = "Terminess Nerd Font";
        package = pkgs.nerd-fonts.terminess-ttf;
      };
      sansSerif = {
        name = "Terminess Nerd Font";
        package = pkgs.nerd-fonts.terminess-ttf;
      };
      serif = {
        name = "Terminess Nerd Font";
        package = pkgs.nerd-fonts.terminess-ttf;
      };

      sizes = {
        applications = 15;
      };
    };
  };
}
