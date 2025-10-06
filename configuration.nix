{ config, lib, pkgs, ... }: {
    imports = [ 
      ./hardware-configuration.nix
      ./nprodanov.nix
      ./plasma6.nix
    ];

    networking.hostName = "nprodanov-pc";
    boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
        systemd-boot.edk2-uefi-shell.enable = true;
        systemd-boot.windows = {
        "11" = {
            title = "Windows 11";
            efiDeviceHandle = "HD0b";
        };
        };
    };

    time.timeZone = "Europe/Sofia";
    nix.settings = {
        experimental-features = [ "nix-command" "flakes" ];
    };
    networking.networkmanager.enable = true;

    nixpkgs.config.allowUnfree = true;
    programs.nix-ld.enable = true;
    environment.systemPackages = with pkgs; [
        vim
        zip
        unzip
        git
        ffmpeg
        home-manager
        kitty
        inetutils
        nmap
        dnslookup
        libsecret
        git-lfs
        anydesk
        python314
    ];

    system.stateVersion = "24.11";
}