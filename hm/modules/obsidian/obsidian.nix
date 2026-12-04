{
  programs.obsidian = {
    enable = true;
    vaults."caylann" = {
      target = "obsvault/caylann";
      settings = {
        cssSnippets = [
          {
            name = "interface-font";
            text = builtins.readFile ./snippets/interface-font.css;
          }
        ];
      };
    };
  };
}
