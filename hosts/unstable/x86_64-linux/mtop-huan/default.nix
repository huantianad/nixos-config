{
  config,
  pkgs,
  lib,
  inputs,
  ...
}: {
  imports = [
    ../../../home.nix
    ./disk-configuration.nix
    ./hardware-configuration.nix
  ];

  system.stateVersion = "25.11";

  modules = {
    desktop = {
      kde.enable = true;
      random-apps.enable = true;
      fonts.enable = true;
      wayland.enable = true;

      browsers = {
        default = "librewolf";
        librewolf.enable = true;
        chromium.enable = true;
      };

      gaming = {
        enable = true;
        dolphin.enable = false;
        dolphin.setUdevRules = true;
        steam.enable = true;
      };

      programs = {
        aw.enable = false;
        discord.enable = true;
        fcitx.enable = false;
        gamemode.enable = true;
        kitty.enable = true;
        qmk.enable = false;
        tauon = {
          enable = false;
          openFirewall = true;
        };
        xbindkeys.enable = false;
      };
    };

    dev = {
      cc.enable = true;
      tex.enable = false;
      unity.enable = true;
    };

    editors = {
      helix.enable = true;
      vscode.enable = false;
      vim.enable = false;
      rider.enable = false;
    };

    hardware = {
      bluetooth.enable = true;
      nvidia.enable = false;
      pipewire.enable = true;
    };

    services = {
      usbmuxd.enable = false;
    };

    shell = {
      zsh.enable = true;
      direnv.enable = true;
      doas.enable = true;
      git.enable = true;
      gnupg.enable = false;
    };
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Allow nuphy webui to configure keyboard
  services.udev.extraRules = ''
    KERNEL=="hidraw*", ATTRS{idVendor}=="19f5", MODE="0666"
  '';
}
