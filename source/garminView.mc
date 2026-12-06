using Toybox.WatchUi;
using Toybox.System;
using Toybox.Graphics;
using Toybox.Time;
using Toybox.Time.Gregorian;

var currentRouteIndex = 0;

class ShuttleGlanceView extends WatchUi.GlanceView {
    function initialize() {
        GlanceView.initialize();
    }

    function onUpdate(dc) {
        var routes = getActiveRoutes();
        var route = routes[currentRouteIndex];
        
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(0, 2, Graphics.FONT_XTINY, route[:name], Graphics.TEXT_JUSTIFY_LEFT);
        
        var nextBus = getNextBusInfo(route);
        if (nextBus != null) {
            dc.drawText(0, 20, Graphics.FONT_MEDIUM, nextBus[:timeStr] + " (" + nextBus[:countdown] + "m)", Graphics.TEXT_JUSTIFY_LEFT);
        } else {
            dc.drawText(0, 20, Graphics.FONT_MEDIUM, "No more buses", Graphics.TEXT_JUSTIFY_LEFT);
        }
    }
}

class garminView extends WatchUi.View {
    function initialize() {
        View.initialize();
    }

    function onUpdate(dc) {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var routes = getActiveRoutes();
        var route = routes[currentRouteIndex];

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(dc.getWidth() / 2, 6, Graphics.FONT_XTINY, route[:name], Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(dc.getWidth() / 2, 22, Graphics.FONT_XTINY, route[:routeDesc], Graphics.TEXT_JUSTIFY_CENTER);

        var nextBus = getNextBusInfo(route);
        if (nextBus != null) {
            dc.drawText(dc.getWidth() / 2, 55, Graphics.FONT_LARGE, nextBus[:timeStr], Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2, 100, Graphics.FONT_MEDIUM, "In " + nextBus[:countdown] + " mins", Graphics.TEXT_JUSTIFY_CENTER);
        } else {
            dc.drawText(dc.getWidth() / 2, 70, Graphics.FONT_MEDIUM, "Service Ended", Graphics.TEXT_JUSTIFY_CENTER);
        }
        
        dc.drawText(dc.getWidth() / 2, 146, Graphics.FONT_XTINY, "[UP/DOWN] Switch Stop", Graphics.TEXT_JUSTIFY_CENTER);
        dc.drawText(dc.getWidth() / 2, 170, Graphics.FONT_XTINY, "Back to Exit", Graphics.TEXT_JUSTIFY_CENTER);
    }
}

class ShuttleDelegate extends WatchUi.BehaviorDelegate {
    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onPreviousPage() {
        var total = getActiveRoutes().size();
        currentRouteIndex = (currentRouteIndex - 1 + total) % total;
        WatchUi.requestUpdate();
        return true;
    }

    function onNextPage() {
        var total = getActiveRoutes().size();
        currentRouteIndex = (currentRouteIndex + 1) % total;
        WatchUi.requestUpdate();
        return true;
    }
}

function getActiveRoutes() {

    var today = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
    var isWeekend = (today.day_of_week == 7 || today.day_of_week == 1); // Adjust depending on system day mapping (e.g. Sat/Sun)

    if(isWeekend){
        return [
            {
                :name => "Weekend E1 (KDOJ)",
                :routeDesc => "To Kolej 9/10",
                :times => [450, 540, 660, 780, 900, 1020] // 7:30, 9:00, 11:00, 13:00, 15:00, 17:00[cite: 20]
            },
            {
                :name => "Weekend E1 (9/10)",
                :routeDesc => "To KDOJ",
                :times => [480, 570, 690, 810, 930, 1050] // 8:00, 9:30, 11:30, 13:30, 15:30, 17:30[cite: 20]
            },
            {
                :name => "Weekend E2 (KDOJ)",
                :routeDesc => "To Kolej 9/10",
                :times => [480, 600, 720, 840, 960, 1080] // 8:00, 10:00, 12:00, 14:00, 16:00, 18:00[cite: 21]
            },
            {
                :name => "Weekend E2 (9/10)",
                :routeDesc => "To KDOJ",
                :times => [510, 630, 750, 870, 990, 1110] // 8:30, 10:30, 12:30, 14:30, 16:30, 18:30[cite: 21]
            }
        ];
    }
    else{
    return [
        // --- BUS C ROUTES ---
        {
            :name => "Bus C1 (K9/10)",
            :routeDesc => "From Kolej 9/10",
            :times => [420, 435, 450, 465, 480, 495, 510, 525, 540, 555, 570, 585, 675, 695, 715, 735, 755, 795, 815, 835, 855, 875, 960, 980, 1000, 1020, 1040, 1060, 1080, 1100, 1120]
        },
        {
            :name => "Bus C1 (CP)",
            :routeDesc => "From Center Point",
            :times => [675, 695, 715, 735, 755, 795, 815, 835, 855, 875, 960, 980, 1000, 1020, 1040, 1060, 1080, 1100, 1120]
        },
        {
            :name => "Bus C2 (K9/10)",
            :routeDesc => "From Kolej 9/10",
            :times => [430, 445, 460, 475, 490, 505, 520, 535, 550, 565, 580, 595, 685, 705, 725, 745, 765, 805, 825, 845, 865, 885, 990, 1035, 1200, 1215]
        },
        {
            :name => "Bus C2 (CP)",
            :routeDesc => "From Center Point",
            :times => [685, 705, 725, 745, 765, 805, 825, 845, 865, 885, 990, 1035, 1200, 1215, 1320, 1380]
        },
        {
            :name => "Bus C3 (K9/10)",
            :routeDesc => "From Kolej 9/10",
            :times => [440, 455, 470, 485, 500, 515, 530, 545, 560, 575, 590, 605, 700, 720, 740, 760, 780, 820, 840, 860, 880, 900, 975, 995, 1025, 1045, 1065, 1085, 1105, 1125, 1140]
        },
        {
            :name => "Bus C3 (CP)",
            :routeDesc => "From Center Point",
            :times => [700, 720, 740, 760, 780, 820, 840, 860, 880, 900, 975, 995, 1025, 1045, 1065, 1085, 1105, 1125, 1140]
        },

        // --- BUS E ROUTES ---
        {
            :name => "Bus E1 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [420, 450, 480, 510, 540, 570, 660, 690, 720, 750, 780, 810, 840, 870, 900, 960, 990, 1020, 1050, 1080]
        },
        {
            :name => "Bus E1 (Cluster)",
            :routeDesc => "From Cluster (T02)",
            :times => [660, 690, 720, 750, 780, 810, 840, 870, 900, 960, 990, 1020, 1050, 1080]
        },
        {
            :name => "Bus E2 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [430, 460, 490, 520, 550, 580, 675, 705, 735, 765, 795, 825, 855, 885, 915, 975, 1005, 1035, 1065, 1095]
        },
        {
            :name => "Bus E2 (Cluster)",
            :routeDesc => "From Cluster (T02)",
            :times => [675, 705, 735, 765, 795, 825, 855, 885, 915, 975, 1005, 1035, 1065, 1095]
        },
        {
            :name => "Bus E3 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [440, 470, 500, 530, 560, 590, 690, 720, 750, 780, 810, 840, 870, 900, 930, 990, 1020, 1050, 1080, 1110]
        },
        {
            :name => "Bus E3 (Cluster)",
            :routeDesc => "From Cluster (T02)",
            :times => [690, 720, 750, 780, 810, 840, 870, 900, 930, 990, 1020, 1050, 1080, 1110]
        },
        {
            :name => "Bus E4 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [450, 480, 510, 540, 570, 600, 705, 735, 765, 795, 825, 855, 885, 915, 945, 1005, 1035, 1065, 1095, 1125]
        },
        {
            :name => "Bus E4 (Cluster)",
            :routeDesc => "From Cluster (T02)",
            :times => [705, 735, 765, 795, 825, 855, 885, 915, 945, 1005, 1035, 1065, 1095, 1125]
        },
        {
            :name => "Bus E5 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [460, 490, 520, 550, 600, 615, 630, 660, 915, 945, 975, 1020, 1050, 1080]
        },
        {
            :name => "Bus E5 (Cluster)",
            :routeDesc => "From Cluster",
            :times => [490, 520, 550, 580, 630, 660, 945, 975, 1005, 1050, 1080, 1110]
        },
        {
            :name => "Bus E6 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [470, 500, 530, 560, 600, 615, 630, 900, 930, 960, 1020, 1080, 1185, 1215]
        },
        {
            :name => "Bus E6 (CP)",
            :routeDesc => "From CP (FABU)",
            :times => [1200, 1320, 1380]
        
    }
    ];}
}

function getNextBusInfo(route) {
    var clock = System.getClockTime();
    var currentMins = (clock.hour * 60) + clock.min;
    var schedule = route[:times];

    for (var i = 0; i < schedule.size(); i++) {
        var busMins = schedule[i];
        
        var today = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
        if (route[:name].find("Bus C") != null && today.day_of_week == 6 && busMins >= 760 && busMins < 840) {
            continue;
        }

        if (busMins >= currentMins) {
            var diff = busMins - currentMins;
            return {
                :timeStr => formatMinutes(busMins),
                :countdown => diff
            };
        }
    }
    return null;
}

function formatMinutes(totalMins) {
    var h = totalMins / 60;
    var m = totalMins % 60;
    var suffix = (h >= 12) ? "PM" : "AM";
    if (h > 12) { h = h - 12; }
    var mStr = (m < 10) ? ("0" + m) : m.toString();
    return h.toString() + ":" + mStr + " " + suffix;
}