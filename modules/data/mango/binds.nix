{ ... }:

{
  bind = [
    # Inspection Modes: Overview, Jump, Overcircle, Switcher
    "SUPER,Tab,toggleworkspaceoverview,scroll_occupied"
    "SUPER+SHIFT,Tab,toggleworkspaceoverview,scroll_all"
    "ALT,Tab,togglejump"

    # Overcircle bindings
    "SUPER+ALT,j,overcircle,next"
    "SUPER+ALT+SHIFT,j,overcircle,prev"
    "SUPER+CTRL,j,overcircle,current_next"
    "SUPER+CTRL+SHIFT,j,overcircle,current_prev"

    # Switcher bindings (Alt-Tab visual switcher)
    "ALT,grave,switcher,next"
    "ALT+SHIFT,grave,switcher,prev"
    "SUPER+ALT,grave,switcher,all_tag_next"
    "SUPER+ALT+SHIFT,grave,switcher,all_tag_prev"

    # Layout switching bindings
    "SUPER,n,switch_layout"
    "SUPER,s,setlayout,scroller"
    "SUPER+ALT,s,setlayout,vertical_scroller"
    "SUPER+ALT,t,setlayout,tile"
    "SUPER,m,setlayout,monocle"

    # Scroller stack & proportion controls
    "SUPER+CTRL+ALT,h,scroller_stack,left"
    "SUPER+CTRL+ALT,l,scroller_stack,right"
    "SUPER+CTRL+ALT,k,scroller_stack,up"
    "SUPER+CTRL+ALT,j,scroller_stack,down"
    "SUPER+ALT,1,set_proportion,0.33"
    "SUPER+ALT,2,set_proportion,0.5"
    "SUPER+ALT,3,set_proportion,1.0"

    # Core Application & Window Management Keybindings
    "SUPER,q,killclient"
    "SUPER+SHIFT,e,spawn_shell,pkill -x fuzzel || fuzzel-logout"
    "SUPER,Return,spawn,footclient"
    "SUPER,t,spawn,footclient"
    "SUPER,Space,spawn_shell,pkill -x fuzzel || fuzzel"
    "SUPER,d,spawn,thunar"
    "SUPER+ALT,e,spawn,thunar"
    "SUPER,f,spawn,firefox"
    "SUPER+CTRL,t,spawn,tor-browser"
    "SUPER,c,spawn,footclient -e nvim"
    "SUPER,o,toggle_named_scratchpad,nvim-scratchpad,none,nvim-scratchpad"
    "SUPER+SHIFT,c,spawn,zeditor"
    "SUPER,a,spawn,antigravity"
    "SUPER+CTRL,a,spawn,antigravity-ide"
    "SUPER+SHIFT,b,spawn,footclient -e btop"
    "SUPER+SHIFT,q,spawn_shell,systemctl --user restart dashq.service"
    "SUPER+ALT,w,spawn_shell,dashq ipc call popup toggle weather"
    "SUPER+ALT,c,spawn_shell,dashq ipc call popup toggle clock"
    "SUPER+ALT,m,spawn_shell,dashq ipc call popup toggle music"
    "SUPER+ALT,d,spawn_shell,dashq ipc call popup toggle controlcenter"
    "SUPER+CTRL,k,spawn_shell,pkill -x fuzzel || fuzzel-keybinds"
    "SUPER,w,spawn_shell,pkill -x waytrogen || waytrogen"
    "SUPER+SHIFT,v,togglefloating"
    "SUPER+SHIFT,m,switch_proportion_preset"
    "SUPER+SHIFT,n,togglemaximizescreen"
    "SUPER+CTRL,l,spawn_shell,dashq lock"
    "SUPER,F9,spawn,toggle-night-mode"

    # Window focus navigation
    "SUPER,h,focusdir,left"
    "SUPER,l,focusdir,right"
    "SUPER,k,focusdir,up"
    "SUPER,j,focusdir,down"

    # Window movement
    "SUPER+SHIFT,h,exchange_client,left"
    "SUPER+SHIFT,l,exchange_client,right"
    "SUPER+SHIFT,k,exchange_client,up"
    "SUPER+SHIFT,j,exchange_client,down"

    # Resize focused window
    "SUPER+ALT,Left,resizewin,-50,+0"
    "SUPER+ALT,Right,resizewin,+50,+0"
    "SUPER+ALT,Up,resizewin,+0,-50"
    "SUPER+ALT,Down,resizewin,+0,+50"

    # Move floating window
    "SUPER+CTRL,Left,movewin,-50,+0"
    "SUPER+CTRL,Right,movewin,+50,+0"
    "SUPER+CTRL,Up,movewin,+0,-50"
    "SUPER+CTRL,Down,movewin,+0,+50"

    # Niri-style Dynamic Workspace Navigation (Vertical Workspaces)
    "SUPER,BracketLeft,viewtoleft,0"
    "SUPER,BracketRight,viewtoright,0"
    "SUPER,Left,viewtoleft,0"
    "SUPER,Right,viewtoright,0"
    "SUPER,Up,viewtoleft,0"
    "SUPER,Down,viewtoright,0"

    # Move window between vertical workspaces
    "SUPER+SHIFT,BracketLeft,tagtoleft,0"
    "SUPER+SHIFT,BracketRight,tagtoright,0"
    "SUPER+SHIFT,Left,tagtoleft,0"
    "SUPER+SHIFT,Right,tagtoright,0"
    "SUPER+SHIFT,Up,tagtoleft,0"
    "SUPER+SHIFT,Down,tagtoright,0"

    # Tags / Workspaces (1 and 2 always active, dynamically expanding to 9)
    "SUPER,1,view,1"
    "SUPER,2,view,2"
    "SUPER,3,view,3"
    "SUPER,4,view,4"
    "SUPER,5,view,5"
    "SUPER,6,view,6"
    "SUPER,7,view,7"
    "SUPER,8,view,8"
    "SUPER,9,view,9"

    "SUPER+SHIFT,1,tag,1"
    "SUPER+SHIFT,2,tag,2"
    "SUPER+SHIFT,3,tag,3"
    "SUPER+SHIFT,4,tag,4"
    "SUPER+SHIFT,5,tag,5"
    "SUPER+SHIFT,6,tag,6"
    "SUPER+SHIFT,7,tag,7"
    "SUPER+SHIFT,8,tag,8"
    "SUPER+SHIFT,9,tag,9"

    # Screenshot tool
    "SUPER+SHIFT,s,spawn_shell,grim -g \"$(slurp -b 00000000 -c d8a657ff)\" - | satty -f -"

    # Fnott Notifications
    "SUPER,BackSpace,spawn,fnottctl dismiss"
    "SUPER+SHIFT,BackSpace,spawn,fnottctl dismiss all"
    "SUPER+ALT,n,spawn,fnottctl actions"

    # Screen Recording
    "SUPER+SHIFT,r,spawn,screen-record m"
    "SUPER,Escape,spawn,pkill -SIGINT -x wf-recorder"

    # Reload configuration
    "SUPER,r,reload_config"
  ];

  bindl = [
    # Audio and brightness keys
    "NONE,XF86AudioRaiseVolume,spawn,pamixer -i 5"
    "NONE,XF86AudioLowerVolume,spawn,pamixer -d 5"
    "NONE,XF86AudioMute,spawn,pamixer -t"
    "NONE,XF86MonBrightnessUp,spawn,brightnessctl set +5%"
    "NONE,XF86MonBrightnessDown,spawn,brightnessctl set 5%-"
    "NONE,XF86AudioPlay,spawn,playerctl play-pause"
    "NONE,XF86AudioNext,spawn,playerctl next"
    "NONE,XF86AudioPrev,spawn,playerctl previous"
  ];

  mousebind = [
    # Floating window mouse move & resize
    "SUPER,btn_left,moveresize,curmove"
    "SUPER,btn_right,moveresize,curresize"
  ];
}
