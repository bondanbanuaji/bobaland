import QtQuick
import Quickshell
import Quickshell.Io

// the dock's pinned apps, read from the file the dock keeps, for a preview
FileView {
    id: pins

    property var apps: []

    path: Quickshell.shellDir + "/bobalanddocks/pinned.json"
    blockLoading: true
    printErrors: false
    watchChanges: true
    onFileChanged: reload()
    onLoaded: {
        try {
            pins.apps = (JSON.parse(text()).pinnedApps || []).filter((a) => {
                return a && a.command;
            });
        } catch (e) {
            pins.apps = [];
        }
    }
}
