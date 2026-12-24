// Initial layout only. Never remove an existing panel or run on every login.
var wall = "file:///usr/share/wallpapers/ARIA-Underground/contents/images/1920x1080.jpg";
var screens = desktops();
for (var i = 0; i < screens.length; ++i) {
    var desk = screens[i];
    desk.wallpaperPlugin = "org.kde.image";
    desk.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    desk.writeConfig("Image", wall);
}
if (panels().length === 0) {
    var bar = new Panel();
    bar.location = "bottom";
    bar.height = 48;
    bar.floating = true;
    var menu = bar.addWidget("org.kde.plasma.kickoff");
    menu.currentConfigGroup = ["General"];
    menu.writeConfig("icon", "aria-underground");
    menu.writeConfig("favorites", ["aria-center.desktop", "aria-store.desktop", "aria-update.desktop", "aria-hardware-test.desktop", "aria-welcome.desktop", "chromium.desktop", "aria-hardware.desktop", "org.kde.dolphin.desktop", "org.kde.konsole.desktop", "org.kde.kate.desktop", "systemsettings.desktop", "org.kde.plasma-systemmonitor.desktop"]);
    menu.globalShortcut = "Alt+F1";
    bar.addWidget("org.kde.plasma.panelspacer");
    var tasks = bar.addWidget("org.kde.plasma.icontasks");
    tasks.currentConfigGroup = ["General"];
    tasks.writeConfig("launchers", ["applications:chromium.desktop", "applications:org.kde.dolphin.desktop", "applications:org.kde.konsole.desktop", "applications:org.kde.kate.desktop", "applications:aria-center.desktop"]);
    bar.addWidget("org.kde.plasma.panelspacer");
    bar.addWidget("org.kde.plasma.systemtray");
    var clock = bar.addWidget("org.kde.plasma.digitalclock");
    clock.currentConfigGroup = ["Appearance"];
    clock.writeConfig("showDate", true);
    clock.writeConfig("dateFormat", "shortDate");
    bar.addWidget("org.kde.plasma.showdesktop");
}
