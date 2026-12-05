{ pkgs, ... }:
{
  home.packages = with pkgs; [
    btop
    fastfetch
    ripgrep
    fd
    unzip
    brave-origin
    bat
    eza
  ];
  }
