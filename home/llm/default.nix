{ pkgs, ... }:

let
  ollamaContextLength = 131072;
in
{
  _module.args = { inherit ollamaContextLength; };

  home.packages = [ pkgs.opencode ];

  imports = [
    ./ollama.nix
    ./pi-coding-agent.nix
  ];
}
