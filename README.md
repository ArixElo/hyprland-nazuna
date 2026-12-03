# hyprland-nazuna
**Welcome to my Hyprland config, after making my own [Omarchy distro config](https://github.com/ArixElo/my-omarchy-config), I thought, what if I __try__ making my own Hyprland config for distro that i use for many years, which is Arch. However due to recent AUR incidents, I switched to Gentoo almost a month ago, so a couple things are changed in that branch. So here's my take on making a config inspired by my favourite anime character: Nazuna Nanakusa from Call of the Night. P.S: I spent over 15h doing that config without sleep and eating.**

## Branches
- `nazuna-gentoo` ~ this branch, for **Gentoo**.
- `nazuna-lua` ~ Lua config **only for Arch** (Hyprland 0.58+ uses Lua instead of hyprlang).
- `nazuna` ~ the original hyprlang config.

## Prerequisites
- `hyprland` ~ it's obvious.
- `hyprlock` ~ lock screen.
- `hyprpolkitagent` ~ polkit authentication agent.
- `pipewire` + `wireplumber` ~ audio (started with `gentoo-pipewire-launcher`, volume keys use `wpctl`).
- `waybar` ~ I liked how Omarchy had their waybar looking, so I went with similar looks, with some differences.
- `rofi` ~ App launcher with simple looks.
- `wpaperd` ~ for changing wallpapers each reboot, meant for low power PCs. The path is set to `~/.config/nazuna-walls` but for copyright reasons, i can't post any walls that I use here.
- `linux-wallpaperengine` ~ For using Wallpaper Engine wallpapers on my main PC (take a note that "puppet" wallpapers don't work properly yet).
- `hyprshot` ~ for making screenshots.
- `mako` ~ notification daemon.
- `wlogout` ~ Power menu.
- `nautilus` ~ GUI file manager.
- `yazi` ~ TUI file manager.
- `wiremix` ~ Audio managing.
- `battop` ~ Battery stats.
- `nmtui` ~ For managing network connection.
- `bluetui` ~ For Bluetooth management.
- `s-tui` ~ CPU stats (opens when you click the temperature in waybar).
- `brightnessctl` and `playerctl` ~ brightness and media keys.
- `fastfetch` ~ Displaying system info.
- `tuigreet` ~ Default login manager.
- `cava`  ~ for my theme.
- `zsh` ~ my favourite shell, with `zsh-autocomplete`, `zsh-autosuggestions` and `zsh-syntax-highlighting`.
- `starship` ~ for the looks in zsh.
- `zoxide` ~ smarter `cd` (`cd` is an alias for `z`).
- `kitty` ~ Default terminal which I use in that config.

Installed with `cargo install` (they end up in `~/.cargo/bin`):
- `wpaperd`
- `wttrbar` ~ for weather in waybar.
- `hyprland-preview-share-picker` ~ screen share picker with previews.

## Installation
There is no install script on this branch, so copy things by hand:
```bash
cp -r fastfetch hypr hyprland-preview-share-picker kitty mako nvim rofi walker waybar wlogout wpaperd yazi ~/.config/
cp starship.toml ~/.config/
cp .zshrc .zshenv .zprofile ~/
mkdir -p ~/.config/zsh && touch ~/.config/zsh/history
```
**You need to manually change your shell from bash to zsh for your user and root respectively with `chsh` and set `/bin/zsh` after so logout or reboot.**

### Things to change for your PC
- `hypr/monitors.lua` ~ by default it uses any monitor at its preferred mode with `1.2` scale. My main PC monitors are there commented out, use them as an example.
- `hypr/hyprland.lua`:
  - `require("workspaces")` is commented out, since `hypr/workspaces.lua` is for my main PC.
  - the `linux-wallpaperengine` lines are for my monitors (`DP-1`, `DP-2`) and my wallpaper ID, change them or remove them if you only use `wpaperd`.
- `waybar/config.jsonc`:
  - the temperature module reads the CPU sensor of my Ryzen PC (`hwmon-path-abs`), change it to yours (`cat /sys/class/hwmon/hwmon*/name` will help).
  - set your location for weather in `custom/weather`.

## Shell
- `.zshenv` adds `~/.cargo/bin` and `~/.opencode/bin` to `PATH`, `.zprofile` adds them again after Gentoo's `/etc/zsh/zprofile` resets `PATH` in login shells.
- `~/.aliases` is loaded if it exists (I keep my `update`/`sync` emerge aliases there).
- Gentoo helpers in `.zshrc`:
  - `accept <file>` ~ edits `/etc/portage/package.accept_keywords/<file>`,
  - `use <file>` ~ edits `/etc/portage/package.use/<file>`,
  - `merge <packages...>` ~ `sudo emerge --ask` with everything you give it.

## Binds
Most are the same as my Omarchy config had, but for the new people let me share them also:

Apps:
- `SUPER+RETURN` ~ Opens terminal (kitty),
- `SUPER+SPACE` ~ Opens app launcher (rofi),
- `SUPER+ESC` ~ Power menu,
- `SUPER+L` ~ Quick account lock (enter password or use your finger to unlock your desktop),
- `SUPER+A` ~ Opens floating cava visualizer,
- `SUPER+B` ~ Opens default browser,
- `SUPER+C` ~ Opens VSCode,
- `SUPER+D` ~ Opens Discord,
- `SUPER+F` ~ Opens File Manager,
- `SUPER+I` ~ Opens Claude,
- `SUPER+G` ~ Opens Steam,
- `SUPER+M` ~ Opens Pear Desktop (YouTube Music client, however you can change it to your preferred music player),
- `SUPER+T` ~ Opens Telegram,
- `SUPER+U` ~ Opens LACT,
- `SUPER+Y` ~ Opens yazi (floating),
- `SUPER+R` ~ Reloads waybar,
- `SUPER+/` ~ Opens the keybinds cheatsheet (pick a bind to run it),
- `SUPER+SHIFT+/` ~ Opens the keybinds cheatsheet (view only).

Windows:
- `SUPER+Q` ~ Quit apps,
- `SUPER+SHIFT+F` ~ Goes to fullscreen mode,
- `SUPER+SHIFT+T` ~ toggle floating or tiling mode (default bind is `SUPER+T`, however as you see that is already reserved by Telegram bind),
- `SUPER+P` ~ Toggles pseudo windows (since Hyprland 0.55+),
- `SUPER+J` ~ Toggles split direction,
- `SUPER+ARROWS` ~ Move focus,
- `SUPER+LEFT MOUSE` ~ Drag window,
- `SUPER+RIGHT MOUSE` ~ Resize window.

Workspaces:
- `SUPER+1..0` ~ Go to workspace 1-10,
- `SUPER+SHIFT+1..0` ~ Move window to workspace 1-10,
- `SUPER+SCROLL` ~ Next/previous workspace,
- `SUPER+S` ~ Toggle scratchpad,
- `SUPER+SHIFT+S` ~ Move window to scratchpad.

Screenshots:
- `Print` ~ Screenshot of a app,
- `SUPER+Print` ~ Screenshot of whole monitor,
- `SUPER+SHIFT+Print` ~ Screenshot of a selected region.

Volume, mic, brightness and media keys work as you'd expect (also on the lock screen).

## Additional info:
- README will be updated with even more **__info__**, if I get any new idea for things that will make my config experience even better.
- P.S: Feel free to fork, edit or whatever do want to do, however in your's fork README, __i'm kindly asking to include me as the original author.__
- Another info, few things were created with help from Claude AI, which helped me a lot with ideas that I had and might have.
If you encounter any problems, hit me up on: [Telegram](t.me/ArixElo), **Discord**: `arixelo`
Results of my configs:
![result of my config](img/results.png)
![second result of my config](img/results2.png)
![third result of my config](img/results3.png)
![fourth result of my config](img/results4.png)
