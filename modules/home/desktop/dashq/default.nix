{ inputs, ... }:

{
  imports = [
    inputs.dashq.homeModules.default
  ];

  programs.dashq = {
    enable = true;
    systemd.enable = true;
    weather.hideCity = true;

    bar.widgets = {
      start = [
        { source = "widgets/LauncherWidget.qml"; order = 10; }
        { source = "widgets/CpuTempWidget.qml"; order = 20; }
        { source = "widgets/TagsWidget.qml"; order = 30; }
        { source = "widgets/FocusedWidget.qml"; order = 40; }
      ];

      end = [
        { source = "widgets/BatteryWidget.qml"; order = 10; }
        { source = "widgets/WeatherWidget.qml"; order = 20; }
        { source = "widgets/SysinfoWidget.qml"; order = 30; }
        { source = "widgets/ClipboardWidget.qml"; order = 40; }
        { source = "widgets/BrightnessWidget.qml"; order = 50; }
        { source = "widgets/VolumeWidget.qml"; order = 60; }
        { source = "widgets/NetworkWidget.qml"; order = 65; }
        { source = "widgets/TrayWidget.qml"; order = 70; }
        { source = "widgets/NotificationsWidget.qml"; order = 80; }
        { source = "widgets/ControlCenterWidget.qml"; order = 90; }
      ];
    };

    # Use the "JSON" button in the Control Center footer to export your
    # customized card order & sizes and paste them here:
    # controlCenter.layout = [ ... ];
  };
}
