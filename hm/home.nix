{
  imports = [
    ./modules
    ./home-packages.nix
    ./nvim-packages.nix
    ~/nixoslocal/hm
  ];

  home = {
    username = "caylann";
    homeDirectory = "/home/caylann";
    stateVersion = "26.05";

    sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
      TERMINAL = "alacritty";
      NNN_FCOLORS = "030304020005060809030509";
      NNN_FIFO="/tmp/nnn.fifo";
      NNN_PLUG="p:preview-tui";
    };

  };
}
