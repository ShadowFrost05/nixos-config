{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # NVIDIA
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    gsp.enable = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  # SHELL & ALIASES
  programs.fish.enable = true;
  environment.shells = [ pkgs.fish ];
  users.defaultUserShell = pkgs.fish;

  environment.shellAliases = {
    conf = "sudo nano /etc/nixos/configuration.nix";
    catconf = "sudo cat /etc/nixos/configuration.nix";
    flake = "sudo nano /etc/nixos/flake.nix";
    catflake = "sudo cat /etc/nixos/flake.nix";
    rebuild = "sudo nixos-rebuild switch --flake /etc/nixos/.";
    flake-update = "cd /etc/nixos && sudo nix flake update";
    cleanup = "sudo nix-collect-garbage -d";    
    ll = "ls -l";
  };

  # SYSTEM
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.blacklistedKernelModules = [ "i2c_nvidia_gpu" ];
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Ulyanovsk";
  i18n.defaultLocale = "ru_RU.UTF-8";

  # DESKTOP
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.xserver.xkb.layout = "us";
  services.printing.enable = true;

  # SOUND
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # USER
  users.users.sincore = {
    isNormalUser = true;
    description = "Sincore";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
      brave
      cava
      fastfetch
      fish
      micro
      git
      discord
      kdePackages.sddm-kcm
    ];
  };

  # PROGRAMS
  programs.firefox.enable = true;
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  #SCRIPTS
  # Создаем скрипт в системном пути
  environment.systemPackages = [
    (pkgs.writeShellScriptBin "sync-nixos" ''
      cd /etc/nixos || exit
      if [ -n "$(git status --porcelain)" ]; then
          sudo git add .
          sudo git commit -m "System update $(date +'%Y-%m-%d %H:%M:%S')"
          sudo git push
      else
          echo "Все чисто, пушить нечего!"
      fi
    '')
  ];

  # Создаем алиас для fish (и для bash тоже)
  programs.fish.shellAliases = {
    sync = "sync-nixos";
  };

  # NIX SETTINGS
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  services.flatpak.enable = true;
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "25.11";
}
