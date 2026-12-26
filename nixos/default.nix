# Системная часть: niri, экран входа, Noctalia, тема Qt/GTK, шрифты,
# консоль, терминал и промпт, Dolphin.
{ lib, ... }:

{
  imports = [
    ./session.nix
    ./theme.nix
    ./shell.nix
    ./filemanager.nix
  ];

  options.rice.greeting = lib.mkOption {
    type = lib.types.str;
    default = "+++ MACHINE SPIRIT AWAITS +++";
    description = "Приветствие на экране входа (tuigreet).";
  };
}
