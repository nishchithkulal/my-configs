{ inputs, lib, pkgs, ... }:
{
  imports = [ inputs.luciole.nixosModules.default ];

  programs.luciole.enable = true;
  services.gvfs.enable = true;       # Trash and network folders

  # Stop the niri module from using Nautilus as the picker
  programs.niri.useNautilus = false;

  xdg.portal = {
    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gtk    # fallback picker
    ];
    config.niri."org.freedesktop.impl.portal.FileChooser" = lib.mkForce [ "luciole" "gtk" ];
  };
}
