{ ... }:
{
  imports = [
    ./niri.nix
    ./umbriel.nix
    ./luciole.nix
    ./kitty.nix
    ./shell-aliases.nix
    ./apps.nix
    ./editors.nix
    ./nvim.nix
    ./obsidian.nix
    ./mouse-cursor.nix
    ./mise.nix
    ./zoxide.nix
    ./ghostty.nix
    ./git.nix
    ./bash.nix
    ./zsh.nix
    ./fish.nix
    ./discord.nix
    ./gwenview.nix
  ];

  home.username = "chaotic_nylo";
  home.homeDirectory = "/home/chaotic_nylo";
  home.stateVersion = "26.05";      # never change
}
