pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property bool active: false

    // logind inhibitor, survives the bar being recreated when the monitor goes away
    Process {
        running: root.active
        command: [
            "systemd-inhibit",
            "--what=sleep",
            "--mode=block",
            "--who=quickshell",
            "--why=Idle inhibitor enabled",
            "sleep",
            "infinity"
        ]
    }
}
