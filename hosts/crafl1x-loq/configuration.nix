{ config, lib, pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  imports =
    [ 
      ./hardware-configuration.nix
    ];

  boot = {
    loader = {
      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        useOSProber = true;
      };
      efi = {
        canTouchEfiVariables = true;
      };
    };
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [ "mem_sleep_default=s2idle" ];
  };

  networking.hostName = "crafl1x-loq"; 

  networking.networkmanager.enable = true;


  time.timeZone = "Europe/Prague";


  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = true; 
    modesetting.enable = true;
    nvidiaSettings = true;
    powerManagement.enable = true;

    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  hardware.bluetooth = {
    enable = true;
  };

  systemd.services."systemd-suspend" = {
    serviceConfig = {
      Environment="SYSTEMD_SLEEP_FREEZE_USER_SESSIONS=false";
    };
  };


  users.users.crafl1x = {
  	isNormalUser = true;
	  extraGroups = [ "wheel" ];
  };
  
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  environment.systemPackages = with pkgs; [
    kitty
    alacritty
    nixfmt
    nixd
    rofi
    vim 
    wget
    killall
    quickshell
    hyprpaper
    qt6.qtwayland
    waybar
    git
  ];
  
  system.stateVersion = "26.05"; 

}

