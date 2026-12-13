{ inputs, ... }:
{
  imports = [ inputs.nixcord.homeModules.nixcord ];

  programs.nixcord = {
    enable = true;

    # Use nixcord's pinned package set: Sunbird needs rustc >= 1.97, while the
    # host nixpkgs (26.05) only provides 1.95.
    useGlobalPkgs = false;

    discord = {
      enable = false;

      phoenix = {
        enable = true;
        sunbird = {
          enable = true;

          config.plugins = {
            # Replaces config.frameless = false (use system frame / Niri no-CSD)
            native-titlebar.enable = true;

            # Direct Equicord/Vencord plugin ports
            clear-urls.enable = true;
            dearrow = {
              enable = true;
              titles = true;
              thumbnails = true;
            };
            fakenitro = {
              enable = true;
              enableStreamQualityBypass = true;
              stickerSize = "160";
              useHyperLinks = true;
              hyperLinkText = "{{NAME}}";
              renderFakeEmojis = true;
              renderFakeStickers = true;
            };
            no-ads = {
              enable = true;
              nitro = true;
              shop = true;
              quests = true;
              gift = true;
            };
            platform-indicators = {
              enable = true;
              memberList = true;
              messageHeaders = true;
              profileBadges = true;
            };
            relationship-notifier = {
              enable = true;
              friends = true;
              requests = true;
              servers = true;
              groups = true;
              offline = true;
            };
            spotify-tweaks = {
              enable = true;
              keepPlayingInVoice = true;
            };
          };
        };
      };
    };
  };
}
