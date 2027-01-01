{ ... }:
{
  networking = {
    useDHCP = false;
    firewall = {
      enable = true;
      allowedTCPPorts = [
        7240 # M&B Warband
        7241 # M&B Warband
        7242 # M&B Warband
        8010 # VLC Chromecast
        9512 # Unified Remote
        11470 # Stremio
        27015 # Steam
        43157 # qbittorrent
        42420 # Vintage Story
      ];
      allowedUDPPorts = [
        4212 # VLC Remote
        9512 # Unified Remote
        27015 # Steam
        59010 # SoundWire
        20100 # Holdfast NaW
        27000 # Holdfast NaW
        8700 # Holdfast NaW
        42420 # Vintage Story
      ];
    };
  };

  systemd.network = {
    enable = true;

    wait-online.anyInterface = true;

    links = {
      "00-random-mac" = {
        enable = true;
        matchConfig.OriginalName = "*";
        linkConfig.MACAddressPolicy = "random";
      };
    };

    netdevs = {
      "10-br0" = {
        enable = true;
        netdevConfig = {
          Name = "br0";
          Kind = "bridge";
        };
      };
    };

    networks = {
      "10-br0" = {
        enable = true;
        matchConfig.Name = "br0";
        DHCP = "no";
        gateway = [ "10.0.0.1" ];
        address = [ "10.0.0.10/24" ];
        dhcpV4Config = {
          UseDNS = false;
          Anonymize = true;
          UseDomains = false;
        };
        dhcpV6Config = {
          UseDNS = false;
        };
        networkConfig = {
          IPv6PrivacyExtensions = true;
          DNSSEC = false;
        };
        dns = [ "10.0.0.20" ];
      };

      "10-eth0" = {
        enable = true;
        matchConfig.Type = "ether";
        bridge = [ "br0" ];
        networkConfig.PrimarySlave = true;
      };
    };
  };
}
