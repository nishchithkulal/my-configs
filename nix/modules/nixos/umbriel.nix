{ inputs, ... }:
{
  imports = [ inputs.umbriel.nixosModules.default ];

  # Second compositor next to niri; pick it in the greeter
  programs.umbriel.enable = true;

  # Prebuilt packages, so Umbriel isn't compiled locally
  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };
}
