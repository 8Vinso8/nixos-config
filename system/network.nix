{
  config,
  hostname,
  lib,
  pkgs,
  ...
}:

let
  throne = config.programs.throne;
in
{
  networking.hostName = hostname;
  networking.networkmanager.enable = true;
  services.resolved.enable = true;
  networking.firewall.enable = false;

  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };

  # Temporary workaround until https://github.com/NixOS/nixpkgs/pull/599039
  # is merged: the throne module's polkit rule does not allow the
  # `set-dns-over-tls` resolve1 action yet, so a polkit prompt appears every
  # time TUN mode is started. Same check as the module: the parent process of
  # the polkit subject must hold cap_net_admin and cap_net_raw.
  # TODO: remove this once the PR lands in nixpkgs.
  security.polkit.extraConfig = lib.mkIf (
    throne.enable
    && throne.tunMode.enable
    && !throne.tunMode.setuid
    && config.services.resolved.enable
  ) ''
    polkit.addRule(function(action, subject) {
      if (action.id !== "org.freedesktop.resolve1.set-dns-over-tls") {
        return polkit.Result.NOT_HANDLED;
      }

      try {
        var parentPid = polkit.spawn(["${lib.getExe' pkgs.procps "ps"}", "-o", "ppid=", subject.pid]).trim();
        var parentCap = polkit.spawn(["${lib.getExe' pkgs.libcap "getpcaps"}", parentPid]).trim();
        if (parentCap.includes("cap_net_admin") && parentCap.includes("cap_net_raw")) {
          return polkit.Result.YES;
        } else {
          return polkit.Result.NOT_HANDLED;
        }
      } catch (e) {
        return polkit.Result.NOT_HANDLED;
      }
    })
  '';
}
