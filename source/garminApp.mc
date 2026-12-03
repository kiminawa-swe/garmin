using Toybox.Application;
using Toybox.WatchUi;

class garminApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function onStart(state) {
    }

    function onStop(state) {
    }

    // Main view opened when tapping the widget
    function getInitialView() {
        return [ new garminView() ];
    }

    // Glance view shown in the watch's widget roll
    function getGlanceView() {
        return [ new ShuttleGlanceView() ];
    }
}

function getApp() {
    return Application.getApp();
}