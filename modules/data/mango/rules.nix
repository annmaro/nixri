{ ... }:

 {
  window_rule = [
    # 1. Full Opacity (1.0) & Maximized Media / Browser Apps (Full width in scroller layout)
    "focused_opacity:1.0,unfocused_opacity:1.0,force_fake_maximize:1,scroller_proportion:1.0,scroller_proportion_single:1.0,app_id:^(helium|firefox|floorp|vivaldi-stable|snd-komelia-MainKt|.vimb-wrapped_|easyeffects|gapless)$"

    # 2. Terminal Emulators & Tools (Increased transparency: 0.70 focused, 0.65 unfocused)
    "focused_opacity:0.70,unfocused_opacity:0.65,app_id:^(footclient|foot|rovr|fileManager|com\\.mitchellh\\.ghostty|Alacritty|org\\.wezfurlong\.wezterm)$"

    # 3. System Management & Media GUIs (Increased transparency: 0.60 focused, 0.55 unfocused)
    "focused_opacity:0.60,unfocused_opacity:0.55,app_id:^(gnome-disks|org\\.gnome\\.Nautilus|pcmanfm|file-roller|steamwebhelper|spotify|com\\.github\\.th_ch\\.youtube_music)$"

    # 4. Editors, Development & Chat Apps (Increased transparency: 0.75 focused, 0.70 unfocused)
    "focused_opacity:0.75,unfocused_opacity:0.70,app_id:^(Emacs|proton\\.vpn\\.app\\.gtk|heroic|lutris|discord|webcord|vesktop|nvim|nvim-wrapper|antigravity(-ide)?|dev\\.zed\\.Zed|code|thunar)$"

    # 5. Media Players (Forced Full Width)
    "force_fake_maximize:1,scroller_proportion:1.0,scroller_proportion_single:1.0,app_id:mpv"
    "force_fake_maximize:1,scroller_proportion:1.0,scroller_proportion_single:1.0,app_id:io\\.github\\.celluloid_player\\.Celluloid"

    # 6. Floating Dialogs & Utilities
    "is_floating:1,app_id:^(tmux-sessionizer|pavucontrol|blueman-manager|nm-applet|nm-connection-editor|nwg-look|qt5ct|qt6ct|yad|app\\.drey\\.Warp|net\\.davidotek\\.pupgui2|Signal|io\\.gitlab\\.theevilskeleton\\.Upscaler|eog)$"

    # 7. Picture-in-Picture (Floating)
    "is_floating:1,title:^Picture-in-Picture$"

    # 8. Neovim Scratchpad (Named Scratchpad)
    "is_named_scratchpad:1,is_floating:1,width:1100,height:750,focused_opacity:0.85,unfocused_opacity:0.75,app_id:^nvim-scratchpad$"
  ];

  layer_rule = [

    # Disable background blur and animation for slurp selection overlay (namespace is "selection")
    "no_blur:1,no_animation:1,layer_name:^(selection|slurp)$"

    # Disable background blur and animation for dashq click-away backdrop
    "no_blur:1,no_animation:1,layer_name:^dashq-backdrop$"

    # Disable compositor animation for dashq bar and popups (BarPopup animates from its bar widget)
    "no_animation:1,layer_name:^dashq$"
    "no_animation:1,layer_name:^dashq-popup$"

    # Disable compositor center-zoom for fnott notifications (anchored top-right)
    "no_animation:1,layer_name:^(fnott|notifications)$"
  ];
}
