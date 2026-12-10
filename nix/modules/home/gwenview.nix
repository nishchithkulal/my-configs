{ pkgs, ... }:

{
  home.packages = with pkgs; [
    gwenview
  ];
}
