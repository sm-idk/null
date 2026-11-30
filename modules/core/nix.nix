{
  inputs, pkgs, ...
}:
{
  # Set `pkgs.unstable` arg
  # _module.args.pkgs.unstable = import inputs.nixpkgs-unstable {
  #   inherit (config.nixpkgs.hostPlatform) system;
  #   inherit (config.nixpkgs) config;
  # };

  nixpkgs.overlays = [
    (final: prev: {
      unstable = import inputs.nixpkgs-unstable {
        inherit (prev.stdenvNoCC.hostPlatform) system;
        inherit (prev) config;
      };
    })
  ];

  # Nix settings
  nix = {
    optimise.automatic = true;
    channel.enable = false;

    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      # Fail fast on dead caches instead of hanging the substituter loop
      connect-timeout = 5;
      substituters = [
        "https://cache.nixos.org/"
        "https://nix-community.cachix.org/"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
      trusted-users = [ "root" "bruno" ];

      extra-substituters = [
        "https://vicinae.cachix.org"
        "https://noctalia.cachix.org"
        "https://nixos-apple-silicon.cachix.org"
        "https://eupkgs.cachix.org"
        "https://wvhulle.cachix.org"
        "https://sonora.cachix.org"
      ];
      extra-trusted-public-keys = [
        "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc="
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
        "nixos-apple-silicon.cachix.org-1:8psDu5SA5dAD7qA0zMy5UT292TxeEPzIz8VVEr2Js20="
        "eupkgs.cachix.org-1:V9Y0HdASNNSU9U6EkXhR1j85bZGRtNgW7wSyTiQrwGU="
        "wvhulle.cachix.org-1:heXx8DZMiRsKUx6l1TxNoF+Nmtmz66QEdsonQzc1ir0="
        "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
      ];

      auto-optimise-store = true;
    };

    # Make builds run with low priority so system stays responsive
    daemonCPUSchedPolicy = "idle";
    daemonIOSchedClass = "idle";
  };

  nixpkgs.config.allowUnfree = true;
  nixpkgs.flake.setNixPath = false;
  chaotic.nyx.nixPath.enable = false;

  # Faster dbus implementation
  services.dbus.implementation = "broker";

  # Disable built-in NixOS documentation
  documentation.nixos.enable = false;

  programs.nh = {
    enable = true;
    package = pkgs.unstable.nh;
  };
}
