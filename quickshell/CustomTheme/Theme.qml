pragma Singleton
import QtQuick
import Quickshell 
import Quickshell.Io 

QtObject { 
    id: root
    
    // Static properties
    readonly property string fontFamily: "ShureTechMono Nerd Font"
    
    // True while the loaded palette is a light one. Derived from the palette
    // itself rather than read from the GTK preference, so it updates atomically
    // with reloadTheme() and stays correct for any hand-written colors.json.
    readonly property bool isLight: background.hslLightness > 0.5

    // Dynamic color properties
    property color background: "#08080a"
    property color error: "#ffb4ab"
    property color error_container: "#93000a"
    property color inverse_on_surface: "#1a1a1e"
    property color inverse_primary: "#3a2f0a"
    property color inverse_surface: "#e2e2e9"
    property color on_background: "#e8d5a3"
    property color on_error: "#690005"
    property color on_error_container: "#ffdad6"
    property color on_primary: "#141001"
    property color on_primary_container: "#e8d5a3"
    property color on_primary_fixed: "#141001"
    property color on_primary_fixed_variant: "#3a2f0a"
    property color on_secondary: "#e8d5a3"
    property color on_secondary_container: "#e8d5a3"
    property color on_secondary_fixed: "#e8d5a3"
    property color on_secondary_fixed_variant: "#51462a"
    property color on_surface: "#e8d5a3"
    property color on_surface_variant: "#e8d5a3"
    property color on_tertiary: "#141001"
    property color on_tertiary_container: "#e8d5a3"
    property color on_tertiary_fixed: "#141001"
    property color on_tertiary_fixed_variant: "#3a2f0a"
    property color outline: "#3f3f45"
    property color outline_variant: "#2a2a2f"
    property color primary: "#c9a227"
    property color primary_container: "#3a2f0a"
    property color primary_fixed: "#e8d5a3"
    property color primary_fixed_dim: "#c9a227"
    property color scrim: "#000000"
    property color secondary: "#e8d5a3"
    property color secondary_container: "#33302a"
    property color secondary_fixed: "#e8d5a3"
    property color secondary_fixed_dim: "#e8d5a3"
    property color shadow: "#000000"
    property color source_color: "#c9a227"
    property color surface: "#0d0d0f"
    property color surface_bright: "#1c1c1f"
    property color surface_container: "#141416"
    property color surface_container_high: "#1c1c1f"
    property color surface_container_highest: "#26262b"
    property color surface_container_low: "#0d0d0f"
    property color surface_container_lowest: "#050507"
    property color surface_dim: "#0a0a0c"
    property color surface_tint: "#c9a227"
    property color surface_variant: "#2a2a2f"
    property color tertiary: "#cbb98f"
    property color tertiary_container: "#3a2f0a"
    property color tertiary_fixed: "#e8d5a3"
    property color tertiary_fixed_dim: "#cbb98f"

    property var themeReader: Process {
        id: reader
        command: ["cat", Quickshell.env("HOME") + "/.config/ml4w/colors/colors.json"]
        
        // REQUIRED: Quickshell needs this to parse the binary stream into text
        stdout: StdioCollector {
            onStreamFinished: {
                // "this.text" contains the full output of the cat command
                var output = this.text.trim();
                
                if (output !== "") {
                    try {
                        var newColors = JSON.parse(output);
                        for (var key in newColors) {
                            if (root.hasOwnProperty(key) && key !== "objectName") {
                                root[key] = newColors[key];
                            }
                        }
                        console.log("Theme colors loaded successfully!");
                    } catch (e) {
                        console.log("Failed to parse theme JSON: " + e);
                    }
                }
            }
        }
    }

    // --- GLOBAL BACKGROUND OPACITY ---
    // Background opacity of the Quickshell surfaces (statusbar, ...), set from
    // the Opacity slider in the sidebar's Appearance section. Stored as a
    // percentage (0-100) in a plain file so other Quickshell configs (dock,
    // power menu) can read and watch the same value:
    //
    //   ~/.config/ml4w/settings/quickshell-opacity
    //
    // -1 while the file is missing or invalid: each surface then keeps its own
    // default opacity.
    property int backgroundOpacity: -1

    // Opacity (0-1) for a surface's background: the global value when it is
    // set, otherwise the surface's own default.
    function surfaceOpacity(fallback) {
        return root.backgroundOpacity >= 0 ? root.backgroundOpacity / 100 : fallback;
    }

    // Persist a percentage. backgroundOpacity is assigned directly so the
    // change is visible at once; the file watcher re-reads the same value.
    // Other configs watching the file (the dock) follow it on their own, even
    // when this save creates the file.
    function saveBackgroundOpacity(percent) {
        let p = Math.max(0, Math.min(100, Math.round(percent)));
        root.backgroundOpacity = p;
        opacityFile.setText(p + "\n");
    }

    property var opacityFile: FileView {
        id: opacityFile
        path: Quickshell.env("HOME") + "/.config/ml4w/settings/quickshell-opacity"
        watchChanges: true
        printErrors: false
        onFileChanged: reload()
        onLoaded: {
            let v = parseInt(text().trim());
            root.backgroundOpacity = isNaN(v) ? -1 : Math.max(0, Math.min(100, v));
        }
        onLoadFailed: root.backgroundOpacity = -1
    }

    // --- BLUR ---
    // Whether Hyprland blurs behind the Quickshell surfaces, mirrored from
    //
    //   ~/.config/ml4w/settings/quickshell-blur
    //
    // ("on"/"off", missing = on), which ml4w-quickshell-blur writes and
    // hypr/conf/ml4w.lua reads. The blur rule uses ignore_alpha, so it also
    // blurs the denser part of a drop shadow and ends in a hard edge around the
    // panel. Surfaces therefore hide their shadow while blur is on.
    property bool blurEnabled: true

    property var blurFile: FileView {
        id: blurFile
        path: Quickshell.env("HOME") + "/.config/ml4w/settings/quickshell-blur"
        watchChanges: true
        printErrors: false
        onFileChanged: reload()
        onLoaded: root.blurEnabled = text().trim() !== "off"
        onLoadFailed: root.blurEnabled = true
    }

    // --- TRANSPARENT BORDER ---
    // Whether the border of the Quickshell surfaces follows the background
    // opacity (on, the default) or stays at fixedBorderOpacity (off). Set from
    // the Transparent Border switch in the sidebar and stored as "on"/"off" in
    //
    //   ~/.config/ml4w/settings/quickshell-transparent-border
    //
    // which the dock and power menu watch as well. Missing = on.
    property bool transparentBorder: true
    readonly property real fixedBorderOpacity: 0.8

    // Opacity (0-1) for a surface's border, given its background opacity.
    function borderOpacity(fillOpacity) {
        return root.transparentBorder ? fillOpacity : root.fixedBorderOpacity;
    }

    function saveTransparentBorder(on) {
        root.transparentBorder = on;
        transparentBorderFile.setText((on ? "on" : "off") + "\n");
    }

    property var transparentBorderFile: FileView {
        id: transparentBorderFile
        path: Quickshell.env("HOME") + "/.config/ml4w/settings/quickshell-transparent-border"
        watchChanges: true
        printErrors: false
        onFileChanged: reload()
        onLoaded: root.transparentBorder = text().trim() !== "off"
        onLoadFailed: root.transparentBorder = true
    }

    function reloadTheme() {
        // Toggle false then true to guarantee Quickshell restarts the cat process
        reader.running = false;
        reader.running = true;
    }

    // Load the JSON colors automatically when Quickshell starts
    // Component.onCompleted: reloadTheme()
}