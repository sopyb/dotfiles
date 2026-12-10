{ pkgs, ... }:

{
  home.packages = with pkgs; [
    commet-chat
    custom.equicord
    element-desktop
    fluxer-bin
    teams-for-linux
    thunderbird
    signal-desktop
    slack
    zapzap
    zoom-us
    # zulip
  ];
}
