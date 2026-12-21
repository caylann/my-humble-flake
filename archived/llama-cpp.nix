{ pkgs, pkgs-unstable, ... }:

{
  environment.systemPackages = [
    (pkgs-unstable.llama-cpp.override {
      rocmSupport = true;
    })
  ];

  environment.variables = {
    HSA_OVERRIDE_GFX_VERSION = "10.3.0";
  };

  systemd.user.services.llama-server = {
    description = "local qwen4 llama.cpp server";
    wantedBy = [ "default.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = ''
        ${pkgs-unstable.llama-cpp.override { rocmSupport = true; }}/bin/llama-server \
          -m /home/caylann/Models/Qwen4-35B-A3B-UD-IQ2_XS-CascadeV3-00001-of-00002.gguf \
          -ngl 25 \
          -c 16384 \
          -np 1 \
          -fa on \
          --cache-type-k q8_0 --cache-type-v q8_0 \
          --sleep-idle-seconds 300 \
          --port 8080
      '';
      Restart = "on-failure";
      Environment = "HSA_OVERRIDE_GFX_VERSION=10.3.0";
    };
  };
}
