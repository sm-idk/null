# Local Nix cache router (manic-systems/ncro).
# Nix gets a single substituter; ncro races all upstream caches in parallel,
# caches the winning route per store path, and streams NARs with no local disk.
{
  inputs,
  lib,
  ...
}:
{
  imports = [ inputs.ncro.nixosModules.default ];

  # Upstream public keys are auto-added to nix.settings.trusted-public-keys
  # by the ncro module.
  services.ncro = {
    enable = true;
    settings.upstreams = [
      {
        url = "https://cache.nixos.org/";
        priority = 10;
        public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
      }
      # Deadlock Mod Manager nightly (github:deadlock-mod-manager/deadlock-mod-manager#nightly)
      # CI pushes the full closure here; priority only breaks latency ties,
      # these paths exist nowhere else so the race always resolves to it.
      {
        url = "https://deadlock-mod-manager.cachix.org";
        priority = 15;
        public_key = "deadlock-mod-manager.cachix.org-1:wUjtzL6yN2i9zTq1YrXHBr0mx3LP7tBGsosk3N+/A/M=";
      }
      {
        url = "https://nyx-cache.chaotic.cx/";
        priority = 20;
        public_key = "nyx-cache.chaotic.cx:dJxTrgMC3V3cFfyIiBQDQorG6k1LsqurH/srpMSq7qk=";
      }
      {
        url = "https://niri.cachix.org/";
        priority = 30;
        public_key = "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964=";
      }
      {
        url = "https://nix-community.cachix.org/";
        priority = 40;
        public_key = "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
      }
      {
        url = "https://vicinae.cachix.org";
        priority = 50;
        public_key = "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc=";
      }
      {
        url = "https://noctalia.cachix.org";
        priority = 60;
        public_key = "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=";
      }
      {
        url = "https://nixos-apple-silicon.cachix.org";
        priority = 70;
        public_key = "nixos-apple-silicon.cachix.org-1:8psDu5SA5dAD7qA0zMy5UT292TxeEPzIz8VVEr2Js20=";
      }
      {
        url = "https://eupkgs.cachix.org";
        priority = 80;
        public_key = "eupkgs.cachix.org-1:V9Y0HdASNNSU9U6EkXhR1j85bZGRtNgW7wSyTiQrwGU=";
      }
      {
        url = "https://wvhulle.cachix.org";
        priority = 90;
        public_key = "wvhulle.cachix.org-1:heXx8DZMiRsKUx6l1TxNoF+Nmtmz66QEdsonQzc1ir0=";
      }
      {
        url = "https://sonora.cachix.org";
        priority = 100;
        public_key = "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q=";
      }
    ];
  };

  # Everything above is routed through ncro; keep a direct official-cache
  # fallback so a rebuild still works while the ncro service is down or
  # during the very first switch that installs ncro itself.
  nix.settings = {
    substituters = lib.mkForce [
      "http://127.0.0.1:8080"
      "https://cache.nixos.org/"
    ];
    extra-substituters = lib.mkForce [ ];
  };

  # Disable nyx/niri auto-added direct substituters; ncro fronts them instead.
  chaotic.nyx.cache.enable = false;
  niri-flake.cache.enable = false;
}
