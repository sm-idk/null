{ inputs, pkgs, ... }:
{
  imports = [
    ../common

    ./nvidia.nix
    ./ncro.nix
    ./hardware-acceleration.nix
    ./hardware-configuration.nix
  ];

  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

  nixos.steam.enable = true;

  networking.hostName = "null";

  # Hardware
  hardware.uinput.enable = true;

  # NT sync primitives for Proton (PROTON_USE_NTSYNC=1)
  boot.kernelModules = [ "ntsync" ];

  services.scx-loader = {
    enable = true;
    config.default_sched = "scx_lavd";
  };

  environment.systemPackages = with pkgs.unstable; [
    gnome-boxes
  ] ++ [
    inputs.deadlock-mod-manager.packages.${pkgs.stdenv.hostPlatform.system}.nightly
  ];

  boot.kernelPackages = pkgs.linuxPackages_cachyos-bore;

  services.hardware.openrgb.enable = true;

  # The state version is required and should stay at the version you
  # originally installed.
  system.stateVersion = "25.05";
}
