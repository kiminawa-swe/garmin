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
            :times => [420, 450, 480, 510, 540, 570, 695, 735, 775, 815, 855, 980, 1020, 1060, 1100]
        },
        {
            :name => "Bus C1 (CP)",
            :routeDesc => "From Center Point",
            :times =>  [435, 465, 495, 525, 555, 585, 675, 715, 755, 795, 835, 875, 960, 1000, 1040, 1080, 1120]
        },
        {
            :name => "Bus C2 (K9/10)",
            :routeDesc => "From Kolej 9/10",
            :times => [430, 460, 490, 520, 550, 580, 705, 745, 785, 825, 865, 990, 1030, 1070, 1185, 1215]
        },
        {
            :name => "Bus C2 (CP)",
            :routeDesc => "From Center Point",
            :times =>  [445, 475, 505, 535, 565, 595, 685, 725, 765, 805, 845, 885, 970, 1010, 1050, 1200, 1320, 1380]
        },
        {
            :name => "Bus C3 (K9/10)",
            :routeDesc => "From Kolej 9/10",
            :times =>[440, 470, 500, 530, 560, 590, 720, 760, 800, 840, 880, 1005, 1045, 1085, 1120]
        },
        {
            :name => "Bus C3 (CP)",
            :routeDesc => "From Center Point",
            :times => [455, 485, 515, 545, 575, 605, 700, 740, 780, 820, 860, 900, 985, 1025, 1065, 1105, 1140]
        },

        // --- BUS E ROUTES ---
        {
            :name => "Bus E1 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times =>[420, 480, 540, 660, 720, 780, 840, 990, 1050]
        },
        {
            :name => "Bus E1 (Cluster)",
            :routeDesc => "From Cluster (T02)",
            :times => [450, 510, 570, 690, 750, 810, 870, 960, 1020, 1080]
        },
        {
            :name => "Bus E2 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [430, 490, 550, 675, 735, 795, 855, 1005, 1065]
        },
        {
            :name => "Bus E2 (Cluster)",
            :routeDesc => "From Cluster (T02)",
            :times =>[460, 520, 580, 705, 765, 825, 885, 975, 1035, 1095]
        },
        {
            :name => "Bus E3 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [440, 500, 560, 690, 750, 810, 870, 1020, 1080]
        },
        {
            :name => "Bus E3 (Cluster)",
            :routeDesc => "From Cluster (T02)",
            :times => [470, 530, 590, 720, 780, 840, 900, 990, 1050, 1110]
        },
        {
            :name => "Bus E4 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [450, 510, 570, 705, 765, 825, 885, 1035, 1095]
        },
        {
            :name => "Bus E4 (Cluster)",
            :routeDesc => "From Cluster (T02)",
            :times =>[480, 540, 600, 735, 795, 855, 915, 1005, 1065, 1125]
        },
        {
            :name => "Bus E5 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [460, 520, 600, 660, 915, 975, 1050]
        },
        {
            :name => "Bus E5 (Cluster)",
            :routeDesc => "From Cluster",
            :times => [490, 550, 630, 690, 945, 1020, 1080]
        },
        {
            :name => "Bus E6 (KDOJ)",
            :routeDesc => "From KDOJ",
            :times => [470, 530, 630, 900, 960, 1050]
        },
        {
            :name => "E6 (Cluster)",
            :routeDesc => "To KDOJ (via D05 Jln Amal)",
            :times => [500, 560, 600, 660, 930, 1020, 1080]
            // 8:20 9:20 10:00 11:00 | 15:30 17:00 18:00
        },
        {
            :name => "E6 Night (KDOJ)",
            :routeDesc => "To CP (FABU)",
            :times => [1185, 1215]
            // 19:45 20:15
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