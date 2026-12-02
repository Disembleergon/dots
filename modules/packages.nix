{ pkgs, config, ... }:
{
  home.packages = with pkgs; [

    # GENERAL
    bitwig-studio
    ardour
    cables
    proton-vpn
    mpv
    telegram-desktop
    typesetter
    fractal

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

  # THUNDERBIRD
  programs.thunderbird.enable = true;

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
