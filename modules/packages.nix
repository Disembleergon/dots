{ pkgs, config, ... }:
{
  home.packages = with pkgs; [

    # GENERAL
    proton-vpn
    typesetter

    # COMMUNICATION
    telegram-desktop
    fractal

    # MEDIA
    bitwig-studio
    ardour
    mixxx
    cables
    mpv

    # DEV
    arduino-ide
    devenv

    # UTILITY
    ffmpeg
  ];

  ##################################################
  ##################################################

  # FIREFOX
  programs.firefox = {
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    enable = true;
  };

  # OBSIDIAN
  programs.obsidian.enable = true;

  # FZF
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  # GCC
  programs.gcc.enable = true;

  # DIRENV
  programs.direnv = {
    enable = true;
    silent = true;
  };

}
