{ pkgs, ... }:
let
  krfb = pkgs.kdePackages.krfb;
  ksd = "${pkgs.kdePackages.libkscreen}/bin/kscreen-doctor";

  vdWait = pkgs.writeShellScript "vd-wait" ''
    for i in $(seq 1 40); do
      ${ksd} -o 2>/dev/null | grep -q 'Virtual-sunshine' && exit 0
      sleep 0.5
    done
    exit 1
  '';

  vdMode = pkgs.writeShellScript "vd-mode" ''
    W="''${1:-1920}"; H="''${2:-1080}"; FPS="''${3:-60}"
    FPS="''${FPS%.*}"
    ${ksd} "output.Virtual-sunshine.addCustomMode.''${W}.''${H}.''${FPS}000.full" || true
    ${ksd} "output.Virtual-sunshine.mode.''${W}x''${H}@''${FPS}"
  '';

  vdUp = pkgs.writeShellScript "vd-up" ''
    ${vdMode} "''${SUNSHINE_CLIENT_WIDTH:-1920}" "''${SUNSHINE_CLIENT_HEIGHT:-1080}" "''${SUNSHINE_CLIENT_FPS:-60}"
  '';
  vdDown = pkgs.writeShellScript "vd-down" ''
    ${vdMode} 1920 1080 60 || true
  '';

  mkApp = app: app // { prep-cmd = [{ do = "${vdUp}"; undo = "${vdDown}"; }]; };
in
{
  systemd.user.services.sunshine-vd = {
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${krfb}/bin/krfb-virtualmonitor --name sunshine --resolution 1920x1080 --scale 1 --password unused --port 5999";
      ExecStartPost = "${vdWait}";
      Restart = "on-failure";
    };
  };

  systemd.user.services.sunshine = {
    after = [ "sunshine-vd.service" ];
    requires = [ "sunshine-vd.service" ];
  };

  services = {
    sunshine = {
      enable = true;
      autoStart = true;
      capSysAdmin = true;
      openFirewall = true;

      package = pkgs.sunshine.override {
        cudaSupport = true;
        cudaPackages = pkgs.cudaPackages;
      };

      settings = {
        capture = "kwin";
        output_name = "Virtual-sunshine";
        encoder = "nvenc";
      };

      applications.apps = map mkApp [
        { name = "Desktop"; }
      ];
    };
  };

  hardware.uinput.enable = true;
}
