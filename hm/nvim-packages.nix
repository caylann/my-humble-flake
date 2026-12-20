{ pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    
    fzf
    ripgrep
    tree-sitter
  ];
}
