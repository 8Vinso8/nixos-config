{ lib, ... }:

{
  programs.mangohud = {
    enable = true;
    enableSessionWide = false;
  };

  # Use direct config text to preserve exact visual line ordering
  # (Home Manager's `settings` attrset sorts keys alphabetically, scrambling the HUD)
  xdg.configFile."MangoHud/MangoHud.conf".text = lib.mkForce ''
    # Position & Appearance (1440p)
    no_display
    legacy_layout=0
    position=top-left
    offset_x=16
    offset_y=16
    round_corners=8
    font_size=20
    background_alpha=0.65

    # Catppuccin Mocha Palette
    background_color=11111b
    text_color=cdd6f4
    gpu_color=a6e3a1
    cpu_color=89b4fa
    vram_color=a6e3a1
    ram_color=89b4fa
    engine_color=cba6f7
    frametime_color=cba6f7

    # Dynamic FPS coloring (<60 red, 60-120 yellow, >120 green)
    fps_color_change
    fps_value=60,120
    fps_color=f38ba8,f9e2af,a6e3a1

    # 1. GPU
    gpu_stats
    gpu_temp
    gpu_junction_temp
    gpu_core_clock
    gpu_power
    gpu_voltage
    gpu_fan
    vram
    gpu_mem_clock
    gpu_mem_temp
    # throttling_status

    # 2. CPU
    cpu_stats
    cpu_temp
    cpu_mhz
    core_load
    core_load_change
    cpu_load_value=50,90
    cpu_load_color=a6e3a1,f9e2af,f38ba8

    # VRM MOS temp (gigabyte_wmi hwmon, temp5).
    # Label is a separate row entry, and exec renders the value in the next
    # table cell on the same row (exec outputs are right-aligned in ~4 chars,
    # so a long single-string value would be clipped).
    custom_text=VRM
    exec=for h in /sys/class/hwmon/hwmon*; do read -r n < "$h/name" 2>/dev/null || continue; if [ "$n" = gigabyte_wmi ]; then read -r v < "$h/temp5_input" && printf '%d°C' $(( (v + 500) / 1000 )); break; fi; done
    ram

    # 3. FPS & Frametime
    fps
    fps_metrics=avg,0.01
    frametime
    frame_timing=1

    # VRR FPS cap (162 FPS for 165Hz, toggleable to unlimited with Shift_L+F1)
    #fps_limit=162,0
    show_fps_limit

    # Keybinds
    toggle_hud=Shift_R+F12
    toggle_hud_position=Shift_R+F11
    toggle_preset=Shift_R+F10
    toggle_fps_limit=Shift_L+F1
  '';
}
