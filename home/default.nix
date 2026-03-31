{ pkgs, username, osConfig, ... }:
{
  nixpkgs.config.allowUnfree = true;

  imports = [

    ./bash
    ./btop
    ./zsh

    ./git.nix
    ./kitty.nix
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";

keyboard = null; # using custom layout

    stateVersion = "22.11";
    sessionVariables.EDITOR = "nvim";

    packages = with pkgs; [
      # settings
      arandr
      brightnessctl

      # messaging
      discord
      firefox-devedition

      # dev
      nix-output-monitor
      gnumake
      lazygit
      tokei
      wakatime-cli

      # misc
    ] ++ (if osConfig.services.pipewire.enable then [
      pamixer
      pavucontrol
    ] else [ ]) ++ [
      fastfetch

      # utils
      peek
      ripgrep
      dconf
      zip
      unzip
      docker-compose
      tree-sitter
      clang-tools

      wofi
      sway-contrib.grimshot

      scom
      python3
      networkmanagerapplet
      nodejs

      vlc
      vscode
      neovim
      obsidian
    ];
  };

  manual.manpages.enable = false;
  programs = {
    dircolors.enable = true;

    direnv = {
      enable = true;
      nix-direnv.enable = true;
      enableZshIntegration = true;
    };

    feh.enable = true;
    home-manager.enable = true;
    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
