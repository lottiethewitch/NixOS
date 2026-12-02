{ config, pkgs, ... }:

{
  services.tailscale = {
    enable = true;
  };

  networking = {
    firewall = {
      enable = true;
      # Always allow traffic from your Tailscale network
      trustedInterfaces = [ config.services.tailscale.interfaceName ];
      # Allow the Tailscale UDP port through the firewall
      allowedUDPPorts = [ config.services.tailscale.port ];
    };
    interfaces = {
      tailscale = {
        wakeOnLan.enable = true;
      };
    };
    nftables.enable = true;
  };

  systemd.services.tailscaled.serviceConfig.Environment = [
    "TS_DEBUG_FIREWALL_MODE=nftables"
  ];

  systemd.network.wait-online.enable = false;
  boot.initrd.systemd.network.wait-online.enable = false;

  environment.systemPackages = with pkgs; [
    # include whatever below :3

  ];
}
