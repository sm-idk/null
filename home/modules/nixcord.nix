{ inputs, pkgs, ... }:
{
  imports = [ inputs.nixcord.homeModules.nixcord ];

  programs.nixcord = {
    enable = true;

    # Use nixcord's pinned package set: Sunbird needs rustc >= 1.97, while the
    # host nixpkgs (26.05) only provides 1.95.
    useGlobalPkgs = false;

    # Use Equibop (native ARM64 Discord client)
    equibop.enable = true;
    equibop.package = pkgs.unstable.equibop;

    # Disable official Discord (not available on aarch64)
    discord.enable = false;

    # Install Phoenix alongside Equibop. Phoenix is Discord's native client
    # (x86_64 and ARM64 Linux, Apple silicon macOS) and does not load
    # Equicord/Vencord plugins. Its plugins come from the Sunbird runtime
    # instead; browse them in User Settings -> Sunbird Settings -> Plugin
    # Catalog after launching Phoenix.
    discord.phoenix = {
      enable = true;
      sunbird.enable = true;

      # Bundle Sunbird plugins declaratively if desired:
      # sunbird.plugins.my-plugin = ./my-plugin.js;
    };

    config = {
      frameless = false;
      autoUpdateNotification = true;

      plugins = {
        webpackTarball = {
          enable = true;
          patched = true;
        };
        equicordHelper = {
          enable = true;
        };
        saveFavoriteGifs.enable = true;
        betterCommands = {
          enable = true;
          autoFillArguments = true;
          # allowNewlinesInCommands = true;
        };
        ghosted = {
          enable = true;
          showDmIcons = true;
        };
        newPluginsManager.enable = true;
        noNitroUpsell.enable = true;
        equicordToolbox.enable = true;
        volumeBooster.enable = true;

        disableDeepLinks.enable = true;
        webContextMenus.enable = true;
        alwaysTrust = {
          enable = true;
          domain = true;
          file = true;
          noDeleteSafety = true;
        };
        betterSettings = {
          enable = true;
          disableFade = true;
          eagerLoad = true;
          organizeMenu = true;
        };
        clearUrls.enable = true;
        consoleJanitor = {
          enable = true;
          disableSpotifyLogger = true;
          whitelistedLoggers = "GatewaySocket; Routing/Utils";
        };
        crashHandler.enable = true;
        dearrow = {
          enable = true;
          replaceElements = 0;
          dearrowByDefault = true;
        };
        fakeNitro = {
          enable = true;
          enableStickerBypass = true;
          enableStreamQualityBypass = true;
          enableEmojiBypass = true;
          transformEmojis = true;
          transformStickers = true;
          stickerSize = 160.0;
          hyperLinkText = "{{NAME}}";
          useStickerHyperLinks = true;
        };
        # favoriteGifSearch = {
        #   enable = true;
        #   searchOption = "hostandpath";
        # };
        noTypingAnimation.enable = true;
        platformIndicators = {
          enable = true;
          colorMobileIndicator = true;
          list = true;
          profiles = true;
          messages = true;
          consoleIcon = "equicord";
        };
        relationshipNotifier = {
          enable = true;
          offlineRemovals = true;
          groups = true;
          servers = true;
          friends = true;
          friendRequestCancels = true;
        };
        replaceGoogleSearch = {
          enable = true;
          customEngineUrl = "https://duckduckgo.com/?q=";
        };
        spotifyCrack = {
          enable = true;
          noSpotifyAutoPause = true;
        };
        webKeybinds.enable = true;
        webScreenShareFixes.enable = true;
      };
    };
  };

  # Ensure desktop entries are available
  xdg.dataFile = {
    "applications/equibop.desktop".text = ''
      [Desktop Entry]
      Categories=Network;InstantMessaging;Chat
      Exec=equibop %U
      GenericName=Internet Messenger
      Icon=equibop
      Keywords=discord;equibop;electron;chat
      Name=Equibop
      StartupWMClass=Equibop
      Type=Application
      Version=1.5
    '';
  };
}
