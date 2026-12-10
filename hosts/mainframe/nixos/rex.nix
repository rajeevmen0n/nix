# Rex (https://superlogical.com), from the stable channel flake (the `rex`
# input; update with `nix flake update rex`).
#
# Runs the login server: callers are identified by tailscale and each gets a
# Rex server running as their own account. Only the default user's Tailscale
# login (private.email, set in nix-private) may log in as that user.
{ config, lib, host, ... }:
let
  user = host.user.username;
  email = config.private.email;
  principal = "tailscale:${email}";

  tailnetPort = 7297;
in {
  services.rex.loginServer = {
    enable = true;
    # Without private.email the account is still declared, so the module's
    # check passes, but no one may use it.
    accounts.${user}.principals = lib.optional (email != null) principal;
    defaults = lib.optionalAttrs (email != null) { ${principal} = user; };
    # Every address of this host's tailscale node, plain HTTP inside the tailnet
    extraListen = [ "tailnet://:${toString tailnetPort}" ];
  };

  # Reachable from the tailnet only, not from the LAN or the internet
  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ tailnetPort ];
}
