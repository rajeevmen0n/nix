{
  lib,
  ...
}: let
  hosts = import ../../config/hosts.nix;
  users = import ../../config/users.nix;
in {
  imports = [
    ./hardware-configuration.nix

    ./nixos/anisette.nix
    ./nixos/authelia
    ./nixos/ddns.nix
    ./nixos/gods-eye-view
    ./nixos/lldap.nix
    ./nixos/minecraft.nix
    ./nixos/needledrop
    ./nixos/nginx.nix
    ./nixos/rex.nix
    ./nixos/headscale
    ./nixos/headplane.nix

    ../../nixos/base.nix
    ../../nixos/private.nix
    ../../nixos/system/networking.nix
    ../../nixos/system/sops.nix
    ../../nixos/system/systemd-boot.nix
    ../../nixos/system/users.nix
  ];

  sops.defaultSopsFile = ./secrets/secrets.yaml;

  networking.hostName = hosts.mainframe.hostname;

  nix.settings = {
    substituters = lib.mkAfter [
      "https://mainframe.cachix.org"
    ];
    trusted-public-keys = lib.mkAfter [
      "mainframe.cachix.org-1:NZMA0UnbQClWKllDyRVm8dmOB2Zju0ULrLJ8qOmOamQ="
    ];
    trusted-users = lib.mkAfter [ "root" users.default.username ];
  };

  services.openssh.enable = true;

  programs.nix-ld.enable = true;

  system.stateVersion = "26.05";
}
