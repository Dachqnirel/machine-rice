# Пользовательская часть (Home Manager): niri, Noctalia, foot, fastfetch,
# neovim, GTK, курсор, обои.
{ lib, ... }:

let
  inherit (lib) mkOption mkEnableOption types;
in
{
  imports = [
    ./niri.nix
    ./noctalia.nix
    ./terminal.nix
    ./desktop.nix
    ./neovim.nix
    ./claude.nix
  ];

  options.rice = {
    display = {
      output = mkOption {
        type = types.str;
        default = "eDP-1";
        description = "Имя экрана (`niri msg outputs`).";
      };
      scale = mkOption {
        type = types.float;
        default = 1.0;
        description = "Масштаб экрана: 1.0 = 100%, 1.25 = 125%.";
      };
    };

    keyboard = {
      layout = mkOption {
        type = types.str;
        default = "us,ru";
        description = "Раскладки xkb через запятую.";
      };
      options = mkOption {
        type = types.str;
        default = "grp:caps_toggle";
        description = "Опции xkb (по умолчанию раскладка переключается Caps Lock).";
      };
    };

    gpuLabel = mkOption {
      type = types.str;
      default = "";
      description = "Подпись видеокарты в fastfetch. Пусто — fastfetch определит сам.";
    };

    neovim.enable = mkOption {
      type = types.bool;
      default = true;
      description = "Neovim как IDE в цветах палитры.";
    };

    niri = {
      extraConfig = mkOption {
        type = types.lines;
        default = "";
        description = "KDL, дописывается в конфиг niri перед биндами: правила окон, spawn-at-startup.";
      };
      extraBinds = mkOption {
        type = types.lines;
        default = "";
        description = "KDL внутри блока binds: свои клавиши.";
      };
    };

    noctalia = {
      barStart = mkOption {
        type = types.listOf types.str;
        default = [ "launcher" "wallpaper" "workspaces" ];
        description = "Виджеты в левой части панели Noctalia.";
      };
      extraConfig = mkOption {
        type = types.lines;
        default = "";
        description = "TOML, дописывается в конец config.toml Noctalia: плагины, настройки виджетов.";
      };
    };

    claudeTheme.enable = mkEnableOption "тему Machine для Claude Code (~/.claude/themes)";
  };
}
