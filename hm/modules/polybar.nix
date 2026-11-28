{ pkgs, ... }:

let
  polybarDwm = pkgs.polybarFull.overrideAttrs (oldAttrs: {
    version = "3.7.1-dwm";
    src = pkgs.fetchFromGitHub {
      owner = "pgrondek";
      repo = "polybar-dwm";
      rev = "09eac084494d90310a5a27a01b32dc515f6db352";
      hash = "sha256-CeJ47CqzO2KZ+QyebxJtramJfVHfdsVgREcFAE7zdeo=";
      fetchSubmodules = true;
    };
    buildInputs = (oldAttrs.buildInputs or [ ]) ++ [ pkgs.jsoncpp ];
    postPatch = (oldAttrs.postPatch or "") + ''
      substituteInPlace lib/dwmipcpp/CMakeLists.txt \
        --replace-quiet "c++11" "c++17" \
        --replace-quiet "CXX_STANDARD 11" "CXX_STANDARD 17"
    '';
    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
      "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
      "-DCMAKE_CXX_STANDARD=17"
    ];
  });
in
{
  home.packages = [ polybarDwm ];
}
