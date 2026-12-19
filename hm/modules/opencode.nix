{ pkgs, ... }:

{
  home.packages = [ pkgs.opencode ];

  home.sessionVariables = {
    OPENCODE_ENABLE_PARALLEL = "1";
  };

  xdg.configFile."opencode/opencode.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/config.json";
    model = "local/qwen4";
    permission = {
      websearch = "allow";
      webfetch = "allow";
    };
    provider = {
      local = {
        npm = "@ai-sdk/openai-compatible";
        name = "llama-server";
        options = {
          baseURL = "http://127.0.0.1:8080";
        };
        models = {
          qwen4 = {
            name = "Qwen4 35B A3B";
            tools = true;
          };
        };
      };
    };
  };
}
