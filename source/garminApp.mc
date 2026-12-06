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

    // Return BOTH the main view and the button delegate here
    function getInitialView() {
        return [ new garminView(), new ShuttleDelegate() ];
    }

    // Glance view shown in the watch's widget roll
    function getGlanceView() {
        return [ new ShuttleGlanceView() ];
    }
}

function getApp() {
    return Application.getApp();
}