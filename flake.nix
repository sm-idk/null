{
  description = " A very bad attempt at making a nice personal NixOS config ";

  inputs = {
    # First‑party (official)
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";

    nixpkgs-unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

    # Home‑manager
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Third‑party custom flakes
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";

    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia.url = "github:noctalia-dev/noctalia";

    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter";

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    euvlok-pkgs.url = "github:euvlok/pkgs";

    sonora.url = "github:sonorahq/sonora";

    bootvine.url = "git+https://codeberg.org/wvhulle/bootvine";

    ncro.url = "github:manic-systems/ncro";

    deadlock-mod-manager.url = "github:deadlock-mod-manager/deadlock-mod-manager/a8efb55b9ccbe63e280c10bce0cff47241ae53aa";

    apple-silicon.url = "github:nix-community/nixos-apple-silicon";

    steam-asahi = {
      # Use the local checkout while developing and testing changes.
      # url = "path:/home/bruno/git/steam-asahi";
      url = "github:sm-idk/steam-asahi/feature/arm64-client";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: {
    nixosModules.default = import ./modules/core;
    homeModules.default = import ./home/modules;
    nixosConfigurations = import ./hosts { inherit inputs; };
  };
}
