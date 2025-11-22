{
  config,
  lib,
  pkgs,
  user,
  inputs,
  ...
}: {
  imports = [ inputs.nixvim.homeModules.nixvim ];
  programs.nixvim = {
    enable = true;
    colorschemes.catppuccin.enable = true;
    plugins.lualine.enable = true;
    extraPlugins = with pkgs.vimPlugins; [
      vim-nix
    ];
  };
  home.shellAliases = {
    vim = "nvim";
    vi = "nvim";
  };
}
