# Values kept out of this public repo. The host's module in nix-private sets
# them; builds without it (the `-public` configurations) get the defaults.
{ lib, ... }:
{
  options.private = {
    email = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "The default user's private email, also their Tailscale login.";
    };
  };
}
