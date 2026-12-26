# Machine

Графитовый рис для NixOS: **niri** + **Noctalia**, палитра base16 Default Dark,
90% серого, красный — только для главного, бронза — для мелочей.

![phase](wallpapers/phase.png)

Одна палитра (`palette.nix`) красит всё сразу: рамки niri, панель и экран
блокировки Noctalia, foot, fastfetch, neovim, GTK 3/4, Qt/KDE (Dolphin, Kate),
консоль и экран входа tuigreet.

| | |
|---|---|
| Композитор | niri, тонкие рамки (красная у активного окна), без теней |
| Панель, лаунчер, уведомления, блокировка | Noctalia |
| Вход | greetd + tuigreet в цветах палитры |
| Терминал | foot (полупрозрачный, с размытием), starship, zsh, fastfetch-ящик *MACHINE SPIRIT* |
| Шрифты | IBM Plex, BlexMono Nerd Font, Terminus в консоли |
| Иконки, курсор | Papirus-Dark (серые папки), Bibata Modern Classic |
| Файлы | Dolphin + KDE-диалоги «Открыть/Сохранить» |
| Редактор | neovim с LSP (Nix, Python, LaTeX, Lua), можно выключить |
| Обои | `phase`, `grid`, `cog` → `~/Pictures/Wallpapers/machine` |

## Установка

В свой `flake.nix`:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    machine-rice.url = "github:Dachqnirel/machine-rice";
    machine-rice.inputs.nixpkgs.follows = "nixpkgs";
    machine-rice.inputs.home-manager.follows = "home-manager";
  };

  outputs = { nixpkgs, home-manager, machine-rice, ... }: {
    nixosConfigurations.my-laptop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        machine-rice.nixosModules.default
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.backupFileExtension = "pre-hm";
          home-manager.users.me = {
            imports = [ machine-rice.homeModules.default ];
            rice.display.scale = 1.25;
            home.stateVersion = "26.05";
          };
        }
      ];
    };
  };
}
```

Потом `sudo nixos-rebuild switch --flake .#my-laptop`, выйти и выбрать сеанс niri
на экране входа. Полный рабочий пример — в [`example/`](example/default.nix):
`nix build .#nixosConfigurations.example.config.system.build.toplevel`.

Уже существующие файлы в `~/.config` Home Manager не удаляет, а переименовывает
в `*.pre-hm`.

## Настройки

| опция (Home Manager) | по умолчанию | |
|---|---|---|
| `rice.display.output` | `"eDP-1"` | имя экрана, см. `niri msg outputs` |
| `rice.display.scale` | `1.0` | масштаб |
| `rice.keyboard.layout` | `"us,ru"` | раскладки xkb |
| `rice.keyboard.options` | `"grp:caps_toggle"` | переключение — Caps Lock |
| `rice.gpuLabel` | `""` | подпись видеокарты в fastfetch |
| `rice.neovim.enable` | `true` | neovim-IDE |
| `rice.claudeTheme.enable` | `false` | тема Machine для Claude Code |
| `rice.niri.extraConfig` | `""` | свой KDL для niri: правила окон, автозапуск |
| `rice.niri.extraBinds` | `""` | свои клавиши (внутри `binds { }`) |
| `rice.noctalia.barStart` | `["launcher" "wallpaper" "workspaces"]` | левая часть панели |
| `rice.noctalia.extraConfig` | `""` | свой TOML для Noctalia: плагины, виджеты |

| опция (NixOS) | по умолчанию | |
|---|---|---|
| `rice.greeting` | `"+++ MACHINE SPIRIT AWAITS +++"` | приветствие на входе |

Цвета, шрифты и скругление окон меняются в одном месте — `palette.nix`.
Свою программу можно покрасить так же: `machine-rice.palette.hex.base08`.

## Клавиши

`Mod` — клавиша Super. Полный список — `Mod+Shift+/`.

| | |
|---|---|
| `Mod+T` | терминал |
| `Mod+Space` / `Mod+D` | запуск программ |
| `Mod+E` | файлы |
| `Mod+S` | центр управления |
| `Mod+Q` | закрыть окно, `Mod+Shift+Q` — все окна |
| `Mod+H/J/K/L`, стрелки | фокус; с `Ctrl` — переместить |
| `Mod+1…9`, `Mod+U/I` | рабочие столы |
| `Mod+R` | ширина колонки 1/3 → 1/2 → 2/3 |
| `Mod+F` / `Mod+Shift+F` | развернуть / на весь экран |
| `Mod+O` | обзор |
| `Super+Alt+L` | блокировка |
| `Print`, `Ctrl+Print`, `Alt+Print` | скриншот области / экрана / окна |

## Палитра

| | | |
|---|---|---|
| `#181818` фон | `#282828` панели | `#383838` выделение |
| `#d8d8d8` текст | `#ab4642` акцент | `#a16946` бронза |
| `#7cafc2` ссылки | `#a1b56c` успех | `#dc9656` предупреждения |
