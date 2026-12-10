{ pkgs, ... }:

{
  imports = [
    # ./spicetify.nix
    ./zen-browser.nix
  ];

  home.packages = with pkgs; with kdePackages;[
    # media
    mpv
    yt-dlp
    pear-desktop
    chatterino7
    easyeffects

    # browsers
    google-chrome
    firefox-devedition
    vivaldi
    vivaldi-ffmpeg-codecs

    # game launchers
    heroic
    itch
    prismlauncher
    emerald-legacy-launcher
    samrewritten
    steam

    #screenshare stuff
    moonlight-qt
    rustdesk-flutter

    # mod managers
    olympus
    r2modman
    bs-manager

    # emulators
    # xemu
    # xenia-canary
    # rpcs3

    # games
    osu-lazer-bin

    # game tools
    gamescope
    goverlay
    mangohud

    # wine stuff
    (bottles.override { removeWarningPopup = true; })
    lutris
    protontricks

    # media creation
    ardour
    # custom.davinci-resolve-studio
    kdenlive
    krita
    inkscape
    obs-studio

    stable.blender
    # unityhub
    godot

    # documents
    obsidian
    # openboard
    libreoffice-qt-stable
    onlyoffice-desktopeditors
  ];
}
