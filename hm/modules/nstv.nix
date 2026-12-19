{
  programs.television.enable = true;

  programs.nix-search-tv = {
    enable = true;
    enableTelevisionIntegration = true;
    settings = {
      indexes = [
        "nixpkgs"
        "nixos"
        "home-manager"
        "nur"
      ];
      update_interval = "168h";
    };
  };
}
