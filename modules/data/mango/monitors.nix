{ ... }:

{
  monitor_rule = [
    # External 4K HDR Display on DP-1: 3840x2160 @ 60Hz, scale 1.5, HDR enabled
    "name:^DP-1$,width:3840,height:2160,refresh:60,x:0,y:0,scale:1.5,hdr:1,hdr_force:1,hdr_max_lum:600,hdr_max_avg_lum:400,primary:1"

    # Laptop / internal display fallback (positioned to right of DP-1 or origin)
    "name:^eDP-1$,width:1920,height:1080,refresh:60,x:2560,y:0,scale:1"
  ];
}
