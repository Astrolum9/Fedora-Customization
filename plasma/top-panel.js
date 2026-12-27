// Adds the top bar as a new panel. It does not touch your existing panels.
var p = new Panel;
p.location = "top";
p.height = 44;
p.lengthMode = "fill";
p.floating = false;
p.opacity = "translucent";

function add(type, group, values) {
    var w = p.addWidget(type);
    if (group) {
        w.currentConfigGroup = [group];
        for (var k in values) w.writeConfig(k, values[k]);
        w.reloadConfig();
    }
    return w;
}

add("org.kde.plasma.kickerdash", "General", {useCustomButtonImage: true, customButtonImage: "view-app-grid-symbolic"});
add("org.kde.plasma.pager");
add("org.kde.plasma.marginsseparator");
add("org.kde.plasma.systemmonitor.memory");
add("org.kde.kdeconnect");
add("org.kde.plasma.panelspacer", "General", {expanding: true});
add("org.kde.plasma.digitalclock", "Appearance", {dateDisplayFormat: 1, dateFormat: "custom", customDateFormat: "MMM d"});
add("org.kde.plasma.panelspacer", "General", {expanding: true});
add("org.kde.plasma.calculator");
add("org.kde.plasma.trash");
add("org.kde.milou");
add("org.kde.plasma.cameraindicator");
add("org.kde.plasma.battery");
add("org.kde.plasma.bluetooth");
add("org.kde.plasma.systemtray");
add("org.kde.plasma.showdesktop");
