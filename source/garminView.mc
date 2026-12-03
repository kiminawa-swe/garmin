using Toybox.WatchUi;
using Toybox.System;
using Toybox.Graphics;

// Glance View (Compact summary in the widget loop)
class ShuttleGlanceView extends WatchUi.GlanceView {
    function initialize() {
        GlanceView.initialize();
    }

    function onUpdate(dc) {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(0, 2, Graphics.FONT_XTINY, "UTM Shuttle (E1)", Graphics.TEXT_JUSTIFY_LEFT);
        
        var nextBus = getNextBusInfo();
        if (nextBus != null) {
            dc.drawText(0, 20, Graphics.FONT_MEDIUM, nextBus[:timeStr] + " (" + nextBus[:countdown] + "m)", Graphics.TEXT_JUSTIFY_LEFT);
        } else {
            dc.drawText(0, 20, Graphics.FONT_MEDIUM, "No more buses today", Graphics.TEXT_JUSTIFY_LEFT);
        }
    }
}

// Detailed View (Opened when clicking into the widget)
class garminView extends WatchUi.View {
    function initialize() {
        View.initialize();
    }

    function onUpdate(dc) {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(dc.getWidth() / 2, 15, Graphics.FONT_MEDIUM, "KDOJ -> Cluster", Graphics.TEXT_JUSTIFY_CENTER);

        var nextBus = getNextBusInfo();
        if (nextBus != null) {
            dc.drawText(dc.getWidth() / 2, 60, Graphics.FONT_LARGE, nextBus[:timeStr], Graphics.TEXT_JUSTIFY_CENTER);
            dc.drawText(dc.getWidth() / 2, 110, Graphics.FONT_SMALL, "In " + nextBus[:countdown] + " minutes", Graphics.TEXT_JUSTIFY_CENTER);
        } else {
            dc.drawText(dc.getWidth() / 2, 70, Graphics.FONT_SMALL, "Service Ended", Graphics.TEXT_JUSTIFY_CENTER);
        }
        
        dc.drawText(dc.getWidth() / 2, 170, Graphics.FONT_XTINY, "Press Back to Exit", Graphics.TEXT_JUSTIFY_CENTER);
    }
}

// Helper function to calculate the next departure time
function getNextBusInfo() {
    // E1 Bus schedule stored as minutes past midnight (e.g., 7:00 AM = 420, 11:00 AM = 660)
    var schedule = [420, 450, 480, 510, 540, 570, 660, 690, 720, 750, 780, 810, 840, 870, 900, 960, 990, 1020, 1050, 1080];
    
    var clock = System.getClockTime();
    var currentMins = (clock.hour * 60) + clock.min;

    for (var i = 0; i < schedule.size(); i++) {
        var busMins = schedule[i];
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