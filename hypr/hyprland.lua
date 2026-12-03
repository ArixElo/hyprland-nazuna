-------------------
---- AUTOSTART ----
-------------------

 hl.on("hyprland.start", function ()
   hl.exec_cmd("waybar")
   hl.exec_cmd("/usr/libexec/hyprpolkitagent")
   hl.exec_cmd("gentoo-pipewire-launcher")
   hl.exec_cmd("~/.cargo/bin/wpaperd")
   hl.exec_cmd("hyprctl setcursor Adwaita 24")
   hl.exec_cmd("linux-wallpaperengine --screen-root DP-1 --bg 3568585209 -f 180  --scaling fill --clamp border")
   -- Second monitor: wait 2s so it starts after the DP-1 instance
   hl.exec_cmd("sleep 2; linux-wallpaperengine --screen-root DP-2 --bg 3568585209 -f 200  --scaling fill --clamp border")
 end)



-- Sourcing other configs
require("input")
require("monitors")
require("lookandfeel")
require("env")
require("windows")
--require("workspaces") -- Workspaces for my main PC
require("bindings")
