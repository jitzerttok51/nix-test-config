{ config, lib, pkgs, ... }: {

  programs.zsh.enable = true;
  users.users.nprodanov = {
    isNormalUser = true;
    home = "/home/nprodanov";
    description = "Nikolay Prodanov";
    extraGroups = [ "wheel" "networkmanager" ];
    password = "vmtest";
    shell = pkgs.zsh;
  };
}