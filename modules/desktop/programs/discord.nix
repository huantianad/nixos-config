{
  options,
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
with lib;
with lib.my; let
  cfg = config.modules.desktop.programs.discord;
in {
  options.modules.desktop.programs.discord = {
    enable = mkBoolOpt false;
  };

  imports = [inputs.nixcord.nixosModules.nixcord];

  config = mkIf cfg.enable {
    programs.nixcord = {
      enable = true;
      user = "huantian";

      discord.phoenix = {
        enable = true;
        clientMod = "sunbird";
      };

      config.plugins.sunbird = {
        bigger-stream-preview.enable = true;
        clear-urls.enable = true;
        # desktop-themes.enable = true;
        double-click-voice-channel.enable = true;
        fakenitro.enable = true;
        fix-embeds.enable = true;
        # global-badges.enable = true;
        keyword-notify = {
          enable = true;
          keywords = ''
            huan
            huantian
          '';
        };
        message-logger.enable = true;
        new-guild-settings.enable = true;
        no-ads.enable = true;
        no-profile-themes.enable = true;
        no-reply-mention.enable = true;
        no-telemetry.enable = true;
        platform-indicators.enable = true;
        relationship-notifier.enable = true;
        send-timestamps.enable = true; #cool
        show-me-your-name.enable = true;
        taptap = {
          enable = true;
          modifier = "ctrl";
        };
        valid-user.enable = true;
        voice-indicator.enable = true;
      };
    };
  };
}
