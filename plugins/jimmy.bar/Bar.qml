import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Services.UPower
import Quickshell.Networking
import Quickshell.Bluetooth
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "../jimmy.shared"
import "../jimmy.shared/Tokens.js" as Tokens
import "../jimmy.shared/BarGeometry.js" as BarGeometry
// The stock weather glyph set (9 conditions, day/night), reused as-is.
import "../jimmy.shared/WeatherIcons.js" as WeatherIcons
import "/usr/share/omarchy/shell/plugins/panels/network/Model.js" as NetworkModel

// The bar: a band across the bottom of the screen (bar.height, 2026-11-30)
// with no background or border of its own, just its elements over the
// wallpaper: three islands on one level, the left ear, the workspaces in
// the centre and the right ear.
// Left ear, an island at island.left-padding (30), two levels, both
// left-justified (Top bar v6): the focused app's title on top; below, tight,
// every other bar widget the layout configures (shown, not curated), then
// Wi-Fi / Bluetooth / mic / agents. The workspaces sit centred in the band
// below the notch.
// Right ear: time, battery, weather (larger), contextual lights.
// The stock panel widgets (audio, Bluetooth, network, power, display, clock,
// weather, agents, microphone) are hosted here, invisible, so their panels and
// keys (Super+Ctrl+A/B/N/P/D, Super+Ctrl+Alt+D) work and drop from the right
// island. Every size is a token in ~/.config/omarchy/shell.toml.
Item {
  id: root

  // Set by the shell (configureBar).
  property string omarchyPath: ""
  property var shell: null
  property var manifest: null
  property var barConfig: null
  property var barWidgetRegistry: null

  // Read back by the shell and other plugins.
  readonly property int barSize: barHeight
  property bool barHidden: false
  readonly property string position: "top"
  readonly property var screenBarSizes: ({})

  // ---------------------------------------------------------------- tokens
  readonly property var tokens: Commons.Color.shellValues
  function num(key, fallback) { return Tokens.num(tokens, key, fallback) }

  readonly property int barHeight: num("bar.height", 44)
  readonly property int notchHeight: num("notch.height", 32)
  readonly property int islandGap: num("island.gap", 3)
  readonly property int islandRadius: num("island.radius", 9)
  readonly property int islandPadding: num("island.padding-x", 10)
  readonly property int islandSpacing: num("island.spacing", 12)
  // Letters and numbers, and glyphs, sized apart (island.text-size,
  // island.glyph-size). The status island's lights have their own size.
  readonly property int textSize: num("island.text-size", 18)
  readonly property int glyphSize: num("island.glyph-size", 20)
  readonly property int statusPadding: num("status.padding-x", 18)
  readonly property int statusSpacing: num("status.spacing", 20)
  readonly property real quietAlpha: num("island.quiet-alpha", 0.72)
  // The right ear's primaries (time, battery, weather) run larger. Time and
  // battery are the Black face at primary.alpha; the weather glyph keeps its
  // own size and colour.
  readonly property int primaryText: num("primary.text-size", 26)
  readonly property int primaryWeight: num("primary.weight", 400)
  readonly property real primaryAlpha: num("primary.alpha", 1)
  // The right ear moves as one by primary.nudge-y (negative is up): a look
  // test on top of the measured centring (2026-11-30).
  readonly property real primaryNudge: num("primary.nudge-y", 0)
  readonly property int notchWidth: num("notch.width", 190)
  // The left island's padding from the screen edge and from the notch, and
  // the gap between the far-left workspaces island and the tray island.
  readonly property int leftPadding: num("island.left-padding", 30)
  readonly property int leftGap: num("island.left-gap", 24)
  // The left ear's single row runs a little larger than its widgets' own
  // size (island.left-scale), scaled as one so its spacing stays in step.
  readonly property real leftScale: num("island.left-scale", 1.2)
  readonly property int quickSlideMs: num("quick.slide-ms", 160)
  // The second level: the gap between its groups and lights, and between
  // stock widgets (their slots carry their own padding).
  readonly property int bandSpacing: num("band.spacing", 10)
  readonly property int bandWidgetSpacing: num("band.widget-spacing", 0)
  readonly property int batteryLow: num("battery.low", 20)
  readonly property int batteryCritical: num("battery.critical", 10)
  readonly property real nearLimit: num("agents.near-limit", 0.85)
  readonly property int fullscreenDebounce: num("fullscreen.debounce-ms", 50)
  readonly property string clockFormat: Tokens.str(tokens, "clock.format", "h:mm")
  // Qt reads "h" as 0-23 unless the format also has AP. So a format without
  // AP is formatted with one (12-hour) and the AM/PM text dropped again:
  // "h:mm" gives 1:05, never 13:05. "HH:mm" stays 24-hour; a format with AP
  // keeps it.
  function clockText(date) {
    var f = root.clockFormat
    if (/ap/i.test(f) || f.indexOf("H") >= 0) return Qt.formatTime(date, f)
    return Qt.formatTime(date, f + " AP").replace(/\s*\S+$/, "")
  }
  readonly property var agentIds: Tokens.str(tokens, "agents.ids", "claude,opencode,grok").split(",").map(function(s) { return s.trim() }).filter(function(s) { return s !== "" })
  readonly property int islandHeight: barHeight - 2 * islandGap
  // The workspace tiles' outer corners (their joints stay nearly square).
  readonly property real workspaceEnd: 6
  // How far the active tile runs below its row, down into the rail's groove.
  readonly property real tileSink: 3
  // In the 36px top bar (2026-12-02), elements are 27px tall, centred (2.5px above and below).
  readonly property int levelHeight: 27

  // Same glass as the launcher and pickers ([launcher] tokens).
  readonly property color islandColor: Util.alpha(Commons.Color.background, num("launcher.panel-background-alpha", 0.70))
  // No island backgrounds or borders (2026-11-30): the bar is its elements
  // over the black top bar, with a thin 1px gray rule along the bottom edge.
  readonly property real ruleGray: num("bar.rule-gray", 0.24)
  // The slot's dark groove (a step above the bar's black, so it reads).
  readonly property real slotGray: num("bar.slot-gray", 0.075)
  readonly property color slotColor: Qt.rgba(slotGray, slotGray, slotGray, 1)
  // The swoop around the open tray: one long curve per side, starting this
  // far outside the tray and easing down to the line below it, finishing
  // bandSpacing inside the tray's edge, clear of its first icon.
  readonly property real scallopSweep: num("bar.scallop-sweep", 20)
  readonly property color ruleColor: Qt.rgba(ruleGray, ruleGray, ruleGray, 1)
  readonly property color ink: Commons.Color.foreground
  readonly property color quiet: Util.alpha(Commons.Color.foreground, quietAlpha)
  readonly property color accent: Commons.Color.accent
  readonly property color urgent: Commons.Color.urgent
  readonly property string fontFamily: Tokens.str(tokens, "ui.font", Style.font.family)
  // Icon glyphs (weather, lights, agents) stay on the Nerd Font.
  readonly property string iconFamily: Style.font.family

  // ----------------------------------------------------------------- data
  MinuteClock { id: clock }

  // The right ear's ink (2026-11-30): the time's visible glyph height sets
  // the weather art's height, and the time and battery are shifted so their
  // ink, not their line box, sits on the bar's centre; so all three are the
  // same height with equal space above and below.
  FontMetrics {
    id: primaryFont
    font.family: root.fontFamily
    font.pixelSize: root.primaryText
    font.weight: root.primaryWeight
  }
  TextMetrics {
    id: primaryInk
    font: primaryFont.font
    text: root.clockText(clock.date)
  }
  readonly property int weatherArtHeight: num("primary.art-height", 27)
  readonly property real inkHeight: primaryInk.tightBoundingRect.height
  readonly property real inkOffset: primaryFont.height / 2 - primaryFont.ascent
    - primaryInk.tightBoundingRect.y - primaryInk.tightBoundingRect.height / 2

  readonly property var battery: UPower.displayDevice
  readonly property int batteryPercent: battery && battery.isPresent ? Math.round(battery.percentage * 100) : -1
  readonly property bool charging: battery ? (battery.state === UPowerDeviceState.Charging
    || battery.state === UPowerDeviceState.PendingCharge) : false
  // Plugged in (charging, or held at its charge limit): the number turns accent.
  readonly property bool pluggedIn: !UPower.onBattery
  // Sparks fired since start (status only: proves they run while charging).
  property int sparks: 0
  property var sparkSides: ({})
  // Low on battery: amber, mixed from the theme's accent toward its urgent
  // red (battery.low-mix), so it reads apart from the plugged-in accent.
  readonly property color lowTone: Qt.tint(root.accent, Util.alpha(root.urgent, num("battery.low-mix", 0.45)))

  // The focused window's full title (a browser's is the page title).

  // First-party services open to bar plugins.
  readonly property var idleService: shell ? shell.firstPartyServiceFor("omarchy.idle") : null
  readonly property var remoteService: shell ? shell.firstPartyServiceFor("omarchy.remote-session") : null
  readonly property var notificationService: shell ? shell.firstPartyServiceFor("omarchy.notifications") : null
  readonly property bool stayAwake: !!idleService && idleService.stayAwake === true
  readonly property bool silenced: !!notificationService && notificationService.doNotDisturb === true
  function toggleStayAwake() { if (idleService) idleService.setIdleEnabled(root.stayAwake) }
  function toggleSilence() { if (notificationService) notificationService.setDoNotDisturb(!root.silenced) }
  readonly property bool remoteActive: !!remoteService && remoteService.active === true
  // Status island. Network: Wi-Fi by signal, ethernet, down (urgent) or
  // Wi-Fi off (dim). Bluetooth: off (dim), on, or a device connected (accent).
  readonly property var netDevices: Networking.devices ? Networking.devices.values : []
  function netDevice(type) {
    var fallback = null
    for (var i = 0; i < netDevices.length; i++) {
      var d = netDevices[i]
      if (!d || d.type !== type) continue
      if (d.connected) return d
      if (!fallback) fallback = d
    }
    return fallback
  }
  readonly property var wifiDevice: netDevice(DeviceType.Wifi)
  readonly property var wiredDevice: netDevice(DeviceType.Wired)
  readonly property var wifiNetwork: {
    var nets = wifiDevice && wifiDevice.networks ? wifiDevice.networks.values : []
    for (var i = 0; i < nets.length; i++) if (nets[i] && nets[i].connected) return nets[i]
    return null
  }
  readonly property string netState: wiredDevice && wiredDevice.connected ? "wired"
    : (wifiNetwork || (wifiDevice && wifiDevice.connected)) ? "wifi"
    : Networking.wifiEnabled ? "down" : "off"
  readonly property string netIcon: netState === "wired" ? "󰈀"
    : netState === "wifi" ? NetworkModel.wifiIconFor(wifiNetwork && wifiNetwork.signalStrength > 0 ? Math.round(wifiNetwork.signalStrength * 100) : 100)
    : netState === "down" ? "󰤮" : "󰤭"
  readonly property var btAdapter: Bluetooth.defaultAdapter
  readonly property bool btOn: !!btAdapter && btAdapter.enabled
  readonly property bool btConnected: {
    var ds = btOn && Bluetooth.devices ? Bluetooth.devices.values : []
    for (var i = 0; i < ds.length; i++) if (ds[i] && ds[i].connected) return true
    return false
  }
  readonly property string btIcon: !btOn ? "󰂲" : btConnected ? "󰂱" : "󰂯"
  readonly property bool micMuted: !!hosts["omarchy.microphone"] && hosts["omarchy.microphone"].muted === true
  readonly property bool micInUse: !!hosts["omarchy.microphone"] && hosts["omarchy.microphone"].inUse === true
  property bool recording: false
  // The second level's width and the room for it in the left island,
  // published by the bar window for status.
  property var band: ({})
  // Super+D leader (Hyprland submap "bar", bindings.lua): while it is held,
  // every element shows its letter.
  property bool leaderActive: false
  // leader.hints = false turns the letters (and the band they need) off.
  readonly property bool showHints: Tokens.str(tokens, "leader.hints", "true") !== "false"
  readonly property int hintSize: num("leader.hint-size", 11)
  // Optical: shifts a capital so the edge crosses its middle (leader.hint-nudge).
  readonly property real hintNudge: num("leader.hint-nudge", -1)

  // Weather: the hosted stock weather widget fetches (stock source and
  // interval); the island reads its loaded panel.
  // The weather widget's panel Loader, found once when the widget loads;
  // Loader.item notifies, so this follows it without re-scanning.
  property var weatherLoader: null
  readonly property var weatherData: weatherLoader ? weatherLoader.item : null
  // The panel's own icon comes only from open-meteo once coordinates are set,
  // and open-meteo refuses curl's default User-Agent on that request (403), so
  // derive it from the current conditions, which fall back to wttr.in.
  // The island's own icon set (WeatherIcons.js): a condition key from the
  // same current reading the stock icon uses.
  property string weatherOverride: ""
  readonly property string weatherIcon: weatherOverride !== "" ? weatherOverride : (weatherData ? WeatherIcons.key(weatherData.current) : "")
  Staleness {
    id: weatherStaleness
    intervalMs: (root.weatherData ? root.weatherData.refreshMinutes : 15) * 60000
    // Offline only when both sources (wttr.in and Open-Meteo) are failing:
    // either one alone still gives a current condition.
    failing: !!root.weatherData && root.weatherData.forecastRetries > 0 && root.weatherData.dailyForecastRetries > 0
  }
  Connections {
    target: root.weatherData
    ignoreUnknownSignals: true
    function onLabelChanged() { weatherStaleness.updatedAt = Date.now() }
    function onReportChanged() { weatherStaleness.updatedAt = Date.now() }
  }
  function loaderIn(item) {
    var kids = item ? item.data || [] : []
    for (var i = 0; i < kids.length; i++)
      if (kids[i] && kids[i].sourceComponent !== undefined && kids[i].item !== undefined) return kids[i]
    return null
  }

  // Agents: usage records (watched files) for the near-limit dot; running =
  // an Omarchy agent window is open. "Waiting" needs the hook (contract only).
  property var agentRecords: ({})
  Variants {
    model: root.agentIds
    FileView {
      required property string modelData
      path: Quickshell.env("HOME") + "/.local/state/omarchy/agents/usage/" + modelData + ".json"
      watchChanges: true
      printErrors: false
      onFileChanged: reload()
      onLoaded: {
        var next = Object.assign({}, root.agentRecords)
        try { next[modelData] = JSON.parse(text()) } catch (e) { delete next[modelData] }
        root.agentRecords = next
      }
    }
  }
  readonly property real agentPeak: {
    var peak = 0
    for (var id in agentRecords) {
      var limits = agentRecords[id] && agentRecords[id].limits
      for (var i = 0; limits && i < limits.length; i++) peak = Math.max(peak, Number(limits[i].percent) || 0)
    }
    return peak
  }
  readonly property bool agentNearLimit: agentPeak >= nearLimit

  function peakOf(record) {
    var peak = -1, limits = record && record.limits
    for (var i = 0; limits && i < limits.length; i++) peak = Math.max(peak, Number(limits[i].percent) || 0)
    return peak
  }
  // The one AI mark's state, worst first: over a limit, near one, an agent
  // window running, or idle. Only what the data can say.
  readonly property string agentState: {
    var worst = -1
    for (var id in agentRecords) worst = Math.max(worst, peakOf(agentRecords[id]))
    if (worst >= 1) return "over"
    if (worst >= nearLimit) return "near"
    return agentRunning ? "running" : "idle"
  }
  readonly property bool agentRunning: {
    var tops = ToplevelManager.toplevels.values
    for (var i = 0; i < tops.length; i++) if (tops[i].appId === "org.omarchy.agent") return true
    return false
  }

  // Screen recording: the recorder pushes `omarchy-shell omarchy.indicators
  // refresh` on start and stop; answer it with one status check (no polling).
  Process {
    id: recordingProbe
    command: ["omarchy-capture-screenrecording", "--status"]
    onExited: function(exitCode) { root.recording = exitCode === 0 }
  }
  function refreshIndicators() { if (!recordingProbe.running) recordingProbe.running = true }
  Component.onCompleted: refreshIndicators()

  ShellIpc {
    target: "omarchy.indicators"
    function refresh(): void { root.refreshIndicators() }
  }

  ShellIpc {
    target: "jimmy.bar"
    function refreshWeather(): void { if (root.weatherData && root.weatherData.refresh) root.weatherData.refresh() }
    function setWeatherIcon(key: string): string { root.weatherOverride = key || ""; return root.weatherIcon }
    function toggle(id: string): bool { return root.toggleBarWidget(id) }
    // Super+Ctrl+Q: the quick-toggles pop-out, from the keyboard.
    function quick(): void { if (root.quickOpen && root.quickKeyboard) root.closeQuick(); else root.openQuick(true) }
    // What the islands are showing, for checking from a terminal.
    function status(): string {
      return JSON.stringify({
        hosted: Object.keys(root.hosts),
        weather: { panel: !!root.weatherData, icon: root.weatherIcon, state: weatherStaleness.state, age: weatherStaleness.ageText,
          retries: root.weatherData ? [root.weatherData.forecastRetries, root.weatherData.dailyForecastRetries] : null },
        battery: { percent: root.batteryPercent, charging: root.charging, pluggedIn: root.pluggedIn, sparks: root.sparks, sides: root.sparkSides },
        lights: { stayAwake: root.stayAwake, remote: root.remoteActive, recording: root.recording, mic: root.micInUse },
        status: { net: root.netState, netIcon: root.netIcon, bluetooth: root.btOn ? (root.btConnected ? "connected" : "on") : "off", micMuted: root.micMuted, micInUse: root.micInUse },
        agents: { state: root.agentState, running: root.agentRunning,
          peaks: Object.keys(root.agentRecords).map(function(id) { return id + " " + root.peakOf(root.agentRecords[id]) }) },
        leader: root.leaderActive,
        silenced: root.silenced,
        metrics: { inkHeight: root.inkHeight, inkOffset: root.inkOffset, weatherArtHeight: root.weatherArtHeight },
        quick: { open: root.quickOpen, keyboard: root.quickKeyboard, hovered: root.trayHovered, index: root.quickIndex, key: root.quickCurrentKey,
          items: root.qItems.map(function(it) { return it.key }) },
        band: root.band,
        inventory: root.inventoryIds.map(function(id) { return id + " " + (root.hosts[id] ? Math.round(root.hosts[id].implicitWidth) : "not loaded") }),
        adopted: adopter.adoptedIds,
        lastAdopt: adopter.lastAttempt
      })
    }
  }

  // --------------------------------------------------- hosted panel widgets
  // Hosted invisibly: the right ear's (clock, weather, power: the battery's
  // panel) and the status lights' widgets, so their panels and keys work and
  // drop from them.
  readonly property var rightHostIds: ["omarchy.clock", root.weatherId, "omarchy.power"]
  // Weather: the user clone (jimmy.weather: the bar's own icon set in its
  // panel) when installed, else stock. Either way it also answers to
  // "omarchy.weather", so leader W and `shell toggle omarchy.weather` work.
  readonly property string weatherId: barWidgetRegistry && barWidgetRegistry.widgets["jimmy.weather"] ? "jimmy.weather" : "omarchy.weather"
  // Panels for the status island's lights drop from the status island.
  // Locus is hosted here so its panel is adopted and its stock arc icon is dropped from inventoryIds.
  readonly property var statusHostIds: ["omarchy.network", "omarchy.bluetooth", "omarchy.microphone", "omarchy.agents", "io.github.cwilliams5.locus"]
  // Shown in the sliding tray: every other widget the bar layout
  // (shell.json bar.layout, all sections) configures, in layout order. Only
  // what the bar already draws its own way, and dividers, are left out.
  // Audio (omarchy.audio) is shown out on the primary tray island, not hidden.
  readonly property var drawnIds: ["omarchy.clock", "omarchy.weather", "jimmy.weather", "omarchy.power", "jimmy.workspaces",
    "omarchy.workspaces", "jimmy.active-window", "omarchy.active-window", "io.github.nikhill-666.divider"]
  readonly property var primaryWidgetIds: ["omarchy.audio"]
  readonly property var inventoryIds: {
    var layout = barConfig && barConfig.layout ? barConfig.layout : {}, out = []
    for (var section in layout) {
      var list = layout[section] || []
      for (var i = 0; i < list.length; i++) {
        var id = list[i] && typeof list[i] === "object" ? list[i].id : list[i]
        if (id && drawnIds.indexOf(id) < 0 && statusHostIds.indexOf(id) < 0 && primaryWidgetIds.indexOf(id) < 0 && out.indexOf(id) < 0) out.push(id)
      }
    }
    return out
  }
  property var hosts: ({})
  property var activePopout: null
  // Hosted panels open in the shared panel language (PanelShell family).
  PanelAdopter { id: adopter }

  function entrySettings(id) {
    var layout = barConfig && barConfig.layout ? barConfig.layout : {}
    for (var section in layout) {
      var list = layout[section] || []
      for (var i = 0; i < list.length; i++) {
        var entry = list[i]
        if (entry && typeof entry === "object" && entry.id === id) {
          var copy = {}
          for (var key in entry) if (key !== "id") copy[key] = entry[key]
          return copy
        }
      }
    }
    return {}
  }

  // Called by the shell for Super+Ctrl+... and `omarchy-shell shell toggle <id>`.
  function summonBarWidget(id) {
    var item = hosts[id]
    if (!item || typeof item.open !== "function") return false
    item.open()
    return true
  }
  function hideBarWidget(id) {
    var item = hosts[id]
    if (!item || typeof item.close !== "function") return false
    item.close()
    return true
  }
  function isBarWidgetOpen(id) {
    var item = hosts[id]
    return !!item && item.opened === true
  }
  function toggleBarWidget(id) {
    return isBarWidgetOpen(id) ? hideBarWidget(id) : summonBarWidget(id)
  }

  Component {
    id: apiComponent
    PluginBarApi {}
  }

  function apiFor(id, size) {
    var api = apiComponent.createObject(root, {
      pluginId: id,
      moduleName: id,
      shell: root.shell ? root.shell.pluginShellForBarEntry(root.manifest ? root.manifest.id : "jimmy.bar", id) : null,
      position: root.position,
      vertical: false,
      _requestPopout: function(owner) {
        if (root.activePopout && root.activePopout !== owner && typeof root.activePopout.close === "function")
          root.activePopout.close()
        root.activePopout = owner
        adopter.adopt(owner, id)
      },
      _releasePopout: function(owner) {
        adopter.release(owner)
        if (root.activePopout === owner) root.activePopout = null
      },
      _popoutCardFor: function(owner) { return null },
      _switchPanelFrom: function(owner, direction) { return false },
      _targetBelongsToWindow: function(target, window) { return false },
      _moduleWidgets: function(requested) { return root.hosts[requested] ? [root.hosts[requested]] : [] },
      _run: function(command) { Quickshell.execDetached(["bash", "-c", String(command)]) }
    })
    api.foreground = Qt.binding(function() { return root.ink })
    api.barForeground = Qt.binding(function() { return root.ink })
    api.background = Qt.binding(function() { return root.islandColor })
    api.urgent = Qt.binding(function() { return root.urgent })
    api.fontFamily = Qt.binding(function() { return root.fontFamily })
    api.barSize = Qt.binding(function() { return size || root.barHeight })
    api.activePopout = Qt.binding(function() { return root.activePopout })
    return api
  }

  // ------------------------------------------------------------- pieces
  // An island: a group of elements laid out in a row on the bar (the bar is
  // the surface; an island has no fill of its own). Centred on centerX unless
  // x is set.
  component Island: Item {
    default property alias content: row.data
    property real centerX: 0
    property int maxWidth: 10000
    property int padding: root.islandPadding
    property int gap: root.islandSpacing
    width: Math.min(maxWidth, row.implicitWidth + 2 * padding)
    height: root.islandHeight
    x: Math.round(centerX - width / 2)
    y: root.islandGap
    Row {
      id: row
      anchors.verticalCenter: parent.verticalCenter
      x: parent.padding
      spacing: parent.gap
    }
  }

  // A status light on the left ear's lower level, at the glyph size. It spans
  // the level's height so its leader letter lands on the level's bottom edge.
  component StatusLight: Item {
    property alias text: glyph.text
    property alias color: glyph.color
    property alias dim: glyph.opacity
    property string target: ""
    signal tapped()
    anchors.verticalCenter: parent ? parent.verticalCenter : undefined
    implicitWidth: glyph.implicitWidth
    implicitHeight: root.levelHeight
    Text {
      id: glyph
      anchors.verticalCenter: parent.verticalCenter
      font.family: root.iconFamily
      font.pixelSize: root.glyphSize
      textFormat: Text.PlainText
    }
    MouseArea {
      anchors.fill: glyph
      anchors.margins: -3
      cursorShape: Qt.PointingHandCursor
      onClicked: parent.target ? root.toggleBarWidget(parent.target) : parent.tapped()
    }
  }

  component Label: Text {
    anchors.verticalCenter: parent ? parent.verticalCenter : undefined
    color: root.quiet
    font.family: root.fontFamily
    font.pixelSize: root.textSize
    font.features: { "tnum": 1 }
    textFormat: Text.PlainText
  }

  // The leader key for an element: a small letter centred on the bottom
  // edge of the element's line (line: that line's height), under the
  // element. Only while the leader is active. The parent must be vertically
  // centred on its line (every bar element is).
  component Hint: Text {
    property int line: root.islandHeight
    visible: root.showHints && root.leaderActive && text !== ""
    anchors.horizontalCenter: parent.horizontalCenter
    // At the bottom of the screen there is nothing below the bar, so the
    // letter sits just inside the line's bottom edge, under its element.
    y: Math.round((line + parent.height) / 2 - height + root.hintNudge)
    z: 10
    color: root.accent
    font.family: root.fontFamily
    font.pixelSize: root.hintSize
    font.features: { "tnum": 1 }
  }

  component Light: Label {
    property bool on: false
    visible: on
    font.family: root.iconFamily
    font.pixelSize: root.glyphSize
  }

  // Click an element to toggle its hosted panel.
  component Tap: MouseArea {
    property string target: ""
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor
    onClicked: root.toggleBarWidget(target)
  }

  // ------------------------------------------------- quick group (Q) & sliding tray
  // Super+D then Q (or Super+Ctrl+Q), or hovering the tray island: opens the
  // sliding tray below the tray island. Navigated with Left/Right arrow keys,
  // Enter to open/toggle, Esc to close.
  // Group members:
  // 1. Primary audio widget (omarchy.audio, out on the tray island)
  // 2. Hidden inventory icons in the sliding tray: Superwhisper, Omapop, FX,
  //    scratchpad, Matrix Screens, Monitor, Tricky Tiles, Menu
  // 3. Agents / AI mark (omarchy.agents) and quick tiles in the sliding tray:
  //    Stay Awake, Silence, Reminder, Locus
  readonly property var qItems: {
    var out = [{ key: "omarchy.audio", type: "widget" }]
    for (var i = 0; i < root.inventoryIds.length; i++) {
      var id = root.inventoryIds[i]
      if (root.statusHostIds.indexOf(id) < 0 && root.drawnIds.indexOf(id) < 0) {
        out.push({ key: id, type: "widget" })
      }
    }
    out.push({ key: "omarchy.agents", type: "widget" })
    out.push({ key: "stay", type: "stay" })
    out.push({ key: "silence", type: "silence" })
    out.push({ key: "reminder", type: "reminder" })
    out.push({ key: "locus", type: "locus" })
    return out
  }
  readonly property string quickCurrentKey: (root.quickIndex >= 0 && root.quickIndex < root.qItems.length) ? root.qItems[root.quickIndex].key : ""

  property bool quickOpen: false
  property bool quickKeyboard: false
  property bool hoverTray: false
  property bool hoverSlidingTray: false
  readonly property bool trayHovered: hoverTray || hoverSlidingTray
  onTrayHoveredChanged: trayHoverTimer.restart()
  property int quickIndex: 0

  Timer {
    id: trayHoverTimer
    interval: root.quickOpen ? 260 : 120
    onTriggered: {
      if (root.trayHovered && !root.quickOpen) root.openQuick(false)
      else if (!root.trayHovered && root.quickOpen && !root.quickKeyboard) root.closeQuick()
    }
  }

  function runQuick(item) {
    if (!item) return
    if (item.type === "stay") {
      root.toggleStayAwake()
      root.closeQuick()
    } else if (item.type === "silence") {
      root.toggleSilence()
      root.closeQuick()
    } else if (item.type === "reminder") {
      root.closeQuick()
      Quickshell.execDetached(["omarchy-shell", "shell", "summon", "jimmy.reminders", "{}"])
    } else if (item.type === "locus") {
      root.closeQuick()
      root.toggleBarWidget("io.github.cwilliams5.locus")
    } else if (item.type === "widget") {
      root.closeQuick()
      root.toggleBarWidget(item.key)
    }
  }

  function openQuick(keyboard) {
    root.quickKeyboard = keyboard
    root.quickIndex = root.qItems.length > 1 ? 1 : 0
    root.quickOpen = true
  }

  function closeQuick() {
    root.quickOpen = false
    root.quickKeyboard = false
  }

  // ------------------------------------------------------------- windows
  Variants {
    model: Quickshell.screens

    Scope {
      id: screenScope
      required property var modelData
      readonly property bool notched: String(modelData.name).indexOf("eDP") === 0
      readonly property var monitor: Hyprland.monitorFor(modelData)

      // Fullscreen = a real fullscreen window (Hyprland flag bit 2) on this
      // screen's active workspace. The bar unmounts after a short debounce so
      // a toggle never flickers; the ears go black.
      readonly property bool underFullscreen: {
        var ws = monitor ? monitor.activeWorkspace : null
        if (!ws) return false
        var tops = Hyprland.toplevels.values
        for (var i = 0; i < tops.length; i++) {
          var t = tops[i]
          // Real fullscreen, or the app-side fullscreen hypr/notch.lua uses
          // to keep a fullscreen window below the notch.
          var ipc = t && t.lastIpcObject
          if (t.workspace && t.workspace.id === ws.id && ipc
              && ((Number(ipc.fullscreen) & 2) !== 0 || Number(ipc.fullscreenClient) === 2)) return true
        }
        return false
      }
      property bool hidden: false
      readonly property var workspaces: {
        var out = []
        var values = Hyprland.workspaces.values
        var activeId = monitor && monitor.activeWorkspace ? monitor.activeWorkspace.id : -1
        for (var i = 0; i < values.length; i++) {
          var ws = values[i]
          if (ws.id <= 0 || !ws.monitor || !monitor || ws.monitor.name !== monitor.name) continue
          var count = ws.toplevels && ws.toplevels.values ? ws.toplevels.values.length : 0
          if (ws.id !== activeId && count === 0) continue
          out.push({ id: ws.id, slot: (ws.id - 1) % 10 + 1, active: ws.id === activeId, windows: count })
        }
        out.sort(function(a, b) { return a.id - b.id })
        return out
      }

      onUnderFullscreenChanged: fullscreenTimer.restart()
      property Timer fullscreenTimer: Timer {
        interval: root.fullscreenDebounce
        onTriggered: screenScope.hidden = screenScope.underFullscreen
      }

      // Top bar back (2026-12-01): 32px black across the top. On eDP-1 the
      // 32px top reserve comes from hypr/monitors.lua (notch cutout), so
      // exclusiveZone here is 0 on notched screens and bar.height elsewhere.
      PanelWindow {
        screen: screenScope.modelData
        visible: !screenScope.hidden
        anchors { top: true; left: true; right: true }
        implicitHeight: 1
        color: "transparent"
        mask: Region {}
        exclusionMode: ExclusionMode.Normal
        exclusiveZone: Math.max(0, root.barHeight - (screenScope.notched ? root.notchHeight : 0))
        WlrLayershell.namespace: "jimmy-bar-reserve"
        WlrLayershell.layer: WlrLayer.Bottom
      }

      PanelWindow {
        id: window
        screen: screenScope.modelData
        visible: !screenScope.hidden
        readonly property var ears: BarGeometry.ears(width, screenScope.notched, root.tokens)
        readonly property var monitor: screenScope.monitor

        anchors { top: true; left: true; right: true }
        // Grow downward when the sliding tray opens or leader letters overhang.
        implicitHeight: root.barHeight + Math.max(root.showHints ? root.hintSize : 0, slidingTray.height > 0 ? root.barHeight : 0)
        mask: Region {
          item: barInput
          Region { item: slidingTrayMask }
        }
        Item { id: barInput; width: window.width; height: root.barHeight }
        Item {
          id: slidingTrayMask
          x: slidingTray.x
          y: slidingTray.y
          width: root.quickOpen ? slidingTray.width : 0
          height: root.quickOpen ? slidingTray.height : 0
        }
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.namespace: "jimmy-bar"
        WlrLayershell.keyboardFocus: root.quickOpen && root.quickKeyboard ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

        // Permanent 32px solid black top bar across the entire width (hides the notch).
        Rectangle {
          width: window.width
          height: root.barHeight
          color: "#000000"
          z: -1
        }

        // The open tray's black, shaped by the swoop: from bar.scallop-sweep
        // outside each side of the tray, one long even curve eases the bar's
        // edge down to the line below the tray (no bend, no straight drop, no
        // square corner), and the same back up. It tracks the tray's slide
        // frame by frame; the tray's own content sits above it.
        Canvas {
          id: trayFlare
          width: window.width
          height: root.barHeight + slidingTray.height + 1
          z: 0
          opacity: slidingTray.opacity
          property real trayX: slidingTray.x
          property real trayW: slidingTray.width
          property real trayH: slidingTray.height
          onTrayXChanged: requestPaint()
          onTrayWChanged: requestPaint()
          onTrayHChanged: requestPaint()
          onWidthChanged: requestPaint()
          onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            if (trayH <= 0.5 || trayW <= 0) return
            var y0 = root.barHeight - 0.5, y1 = Math.round(root.barHeight + trayH) - 0.5
            var x0 = Math.round(trayX), x1 = Math.round(trayX + trayW), sw = root.scallopSweep
            ctx.beginPath()
            var inside = root.bandSpacing, half = (sw + inside) / 2
            ctx.moveTo(x0 - sw, y0 - 1)
            ctx.lineTo(x0 - sw, y0)
            ctx.bezierCurveTo(x0 - sw + half, y0, x0 - sw + half, y1, x0 + inside, y1)
            ctx.lineTo(x1 - inside, y1)
            ctx.bezierCurveTo(x1 - inside + half, y1, x1 - inside + half, y0, x1 + sw, y0)
            ctx.lineTo(x1 + sw, y0 - 1)
            ctx.closePath()
            ctx.fillStyle = "#000000"
            ctx.fill()
          }
        }

        // The rail is a slot (2026-12-02): a 4px dark groove along the bottom
        // of the bar with a muted 1px light line down its middle, following the
        // same swoop around the open tray. The active workspace's cylinder lies
        // in it (the workspace island is drawn above this).
        Canvas {
          id: barRule
          width: window.width
          height: root.barHeight + slidingTray.height + 1
          z: 5
          property real trayX: slidingTray.x
          property real trayW: slidingTray.width
          property real trayH: slidingTray.height
          property real sweep: root.scallopSweep
          property color strokeColor: root.ruleColor
          property color grooveColor: root.slotColor
          onTrayXChanged: requestPaint()
          onTrayWChanged: requestPaint()
          onTrayHChanged: requestPaint()
          onSweepChanged: requestPaint()
          onStrokeColorChanged: requestPaint()
          onGrooveColorChanged: requestPaint()
          onWidthChanged: requestPaint()
          function path(ctx) {
            var y0 = root.barHeight - 2
            ctx.beginPath()
            if (trayH > 0.5 && trayW > 0) {
              var x0 = Math.round(trayX), x1 = Math.round(trayX + trayW), sw = sweep
              var y1 = Math.round(root.barHeight + trayH) - 2
              var inside = root.bandSpacing, half = (sw + inside) / 2
              ctx.moveTo(0, y0)
              ctx.lineTo(x0 - sw, y0)
              ctx.bezierCurveTo(x0 - sw + half, y0, x0 - sw + half, y1, x0 + inside, y1)
              ctx.lineTo(x1 - inside, y1)
              ctx.bezierCurveTo(x1 - inside + half, y1, x1 - inside + half, y0, x1 + sw, y0)
              ctx.lineTo(width, y0)
            } else {
              ctx.moveTo(0, y0)
              ctx.lineTo(width, y0)
            }
          }
          onPaint: {
            var ctx = getContext("2d")
            ctx.clearRect(0, 0, width, height)
            path(ctx)
            ctx.strokeStyle = Qt.rgba(grooveColor.r, grooveColor.g, grooveColor.b, 1)
            ctx.lineWidth = 4
            ctx.stroke()
            path(ctx)
            ctx.strokeStyle = Qt.rgba(strokeColor.r, strokeColor.g, strokeColor.b, 0.7)
            ctx.lineWidth = 1
            ctx.stroke()
          }
        }

        // Keys for the Q group while it has focus.
        Item {
          id: quickKeys
          focus: root.quickOpen && root.quickKeyboard
          onFocusChanged: if (focus) forceActiveFocus()
          Keys.onPressed: function(event) {
            var n = root.qItems.length
            if (n === 0) return
            if (event.key === Qt.Key_Escape) root.closeQuick()
            else if (event.key === Qt.Key_Left) root.quickIndex = (root.quickIndex + n - 1) % n
            else if (event.key === Qt.Key_Right) root.quickIndex = (root.quickIndex + 1) % n
            else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) root.runQuick(root.qItems[root.quickIndex])
            else return
            event.accepted = true
          }
        }
        WlrLayershell.layer: WlrLayer.Top

        Connections {
          target: Hyprland
          function onRawEvent(event) {
            var name = event ? String(event.name) : ""
            // Quickshell does not move a window between its workspaces'
            // toplevel lists on its own, so a workspace reached only by a
            // moved window would be missing from the bar: re-read them.
            if (name === "fullscreen" || name === "movewindowv2" || name === "openwindow" || name === "closewindow") Hyprland.refreshToplevels()
            else if (name === "submap") root.leaderActive = String(event.data) === "bar"
          }
        }






        // --------------------------------------------- far left: workspaces
        // Occupied + active workspaces (accent when active), hugging the right
        // side of the left ear: the island's right edge is anchored, so it
        // grows leftward as workspaces are added and never moves the tray.
        // Modular tiles on a quiet track (2026-12-02): each workspace is a
        // little screen, 27 tall and as wide as the display's own aspect
        // ratio, side by side with a 1px gap, rounded only at the row's ends.
        // One accent pill slides behind the active number. Click a tile to go
        // to it; leader Super+D then 1-9 also works.
        Island {
          id: workspaceIsland
          z: 10
          x: Math.round(2 * window.ears.leftCenter - root.leftPadding - width)
          y: root.islandGap
          height: root.islandHeight
          padding: 0

          Item {
            id: wsTrack
            implicitWidth: workspaceRow.implicitWidth
            implicitHeight: workspaceRow.implicitHeight
            anchors.verticalCenter: parent.verticalCenter

            // The tile's own shape: the display's aspect at 27px tall.
            readonly property real tileH: 27
            readonly property real tileW: Math.round(tileH * screenScope.modelData.width / Math.max(1, screenScope.modelData.height))
            readonly property int count: screenScope.workspaces.length
            // False until the bar has been up a moment, so the first layout does not wiggle.
            property bool settled: false
            Timer { interval: 1500; running: true; onTriggered: wsTrack.settled = true }
            readonly property int activeIndex: {
              for (var k = 0; k < count; k++) if (screenScope.workspaces[k].active) return k
              return -1
            }

            // The track: quiet, flat tiles, rounded only at the row's ends.
            Row {
              spacing: 1
              Repeater {
                model: wsTrack.count
                Rectangle {
                  required property int index
                  width: wsTrack.tileW
                  height: wsTrack.tileH
                  radius: 1.5
                  topLeftRadius: index === 0 ? root.workspaceEnd : radius
                  bottomLeftRadius: index === 0 ? root.workspaceEnd : radius
                  topRightRadius: index === wsTrack.count - 1 ? root.workspaceEnd : radius
                  bottomRightRadius: index === wsTrack.count - 1 ? root.workspaceEnd : radius
                  color: Util.alpha(root.ink, 0.10)
                }
              }
            }

            // The active tile, with its tab and the cylinder that lies in the
            // rail's slot: one piece that slides behind the numbers to the
            // new workspace with the launcher's squash and stretch (CardMotion's
            // springs: X for the travel, Y for the squash). The bottom stays on
            // the rail the whole time, so only the tile's top flexes.
            Item {
              id: piece
              visible: wsTrack.activeIndex >= 0
              readonly property real targetX: Math.max(0, wsTrack.activeIndex) * (wsTrack.tileW + 1)
              property real fromX: targetX
              property real toX: targetX
              property real t: 1
              readonly property real travel: pillMotion.spring(t, 0, pillMotion.xOmega, pillMotion.xZeta)
              readonly property real squash: pillMotion.spring(t, pillMotion.yFrom, pillMotion.yOmega, pillMotion.yZeta)
              readonly property real stretch: 1 + (1 - squash) * 0.5
              x: fromX + (toX - fromX) * travel
              width: wsTrack.tileW
              height: wsTrack.tileH
              // Solid: the accent at 30% already flattened onto the bar's black, so
              // the quiet tile under it never shows through.
              readonly property color tileColor: Qt.rgba(root.accent.r * 0.30, root.accent.g * 0.30, root.accent.b * 0.30, 1)
              onTargetXChanged: {
                fromX = x
                toX = targetX
                t = 0
                slide.restart()
              }
              NumberAnimation { id: slide; target: piece; property: "t"; from: 0; to: pillMotion.settleMs / 1000; duration: pillMotion.settleMs }
              CardMotion { id: pillMotion; card: piece; scrim: piece }

              Rectangle {
                id: activeTile
                width: wsTrack.tileW * piece.stretch
                // Runs down into the rail's groove, to its middle (behind the
                // cylinder); the bottom stays put, only the top flexes.
                height: (wsTrack.tileH + root.tileSink) * piece.squash
                x: (piece.width - width) / 2
                y: piece.height + root.tileSink - height
                radius: root.workspaceEnd
                bottomLeftRadius: 1.5
                bottomRightRadius: 1.5
                color: piece.tileColor
              }
              // The cylinder lying in the slot, over the tile's foot: 25 x 3, rounded ends, the
              // number's own colour (full accent) through its body, a light
              // top edge and a dark underside so it reads round.
              Rectangle {
                width: 25
                height: 3
                x: (piece.width - width) / 2
                y: piece.height + 1.5
                radius: 1.5
                gradient: Gradient {
                  GradientStop { position: 0.0; color: Qt.lighter(root.accent, 1.7) }
                  GradientStop { position: 0.35; color: root.accent }
                  GradientStop { position: 0.6; color: root.accent }
                  GradientStop { position: 1.0; color: Qt.darker(root.accent, 2.4) }
                }
              }
            }

            // Numbers and window-count dots, clickable, over the tile.
            Row {
              id: workspaceRow
              spacing: 1
              Repeater {
                model: screenScope.workspaces
                Item {
                  id: tileRect
                  required property var modelData
                  readonly property int windowCount: modelData.windows || 0
                  width: wsTrack.tileW
                  height: wsTrack.tileH
                  Label {
                    id: slotLabel
                    anchors.centerIn: parent
                    anchors.verticalCenterOffset: tileRect.windowCount > 0 ? 2 : 0
                    text: String(tileRect.modelData.slot)
                    color: tileRect.modelData.active ? root.accent : root.quiet
                    // A wiggle, once, as the tile lands behind it: a shake that
                    // dies away, with a small pop of size on the first swing.
                    SequentialAnimation on rotation {
                      id: wiggle
                      running: false
                      PauseAnimation { duration: 110 }
                      NumberAnimation { to: -16; duration: 70; easing.type: Easing.OutQuad }
                      NumberAnimation { to: 13; duration: 95; easing.type: Easing.InOutQuad }
                      NumberAnimation { to: -8; duration: 85; easing.type: Easing.InOutQuad }
                      NumberAnimation { to: 4; duration: 75; easing.type: Easing.InOutQuad }
                      NumberAnimation { to: 0; duration: 65; easing.type: Easing.InOutQuad }
                    }
                    SequentialAnimation on scale {
                      id: wigglePop
                      running: false
                      PauseAnimation { duration: 110 }
                      NumberAnimation { to: 1.22; duration: 70; easing.type: Easing.OutQuad }
                      NumberAnimation { to: 1.0; duration: 250; easing.type: Easing.OutCubic }
                    }
                  }
                  readonly property bool isActive: modelData.active
                  onIsActiveChanged: if (isActive && wsTrack.settled) { wiggle.restart(); wigglePop.restart() }
                  // Tiny window-count dots under the number (no dots = empty;
                  // capped at 3 dots + "+" if more than 3 windows).
                  Row {
                    visible: tileRect.windowCount > 0
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 3
                    spacing: 3
                    Repeater {
                      model: Math.min(3, tileRect.windowCount)
                      Rectangle {
                        anchors.verticalCenter: parent.verticalCenter
                        width: 2.5
                        height: 2.5
                        radius: 1.25
                        color: tileRect.modelData.active ? root.accent : root.quiet
                        opacity: tileRect.modelData.active ? 0.85 : 0.70
                      }
                    }
                    Text {
                      visible: tileRect.windowCount > 3
                      anchors.verticalCenter: parent.verticalCenter
                      text: "+"
                      color: tileRect.modelData.active ? root.accent : root.quiet
                      opacity: tileRect.modelData.active ? 0.85 : 0.70
                      font.family: root.fontFamily
                      font.pixelSize: 7
                      font.weight: Font.Bold
                    }
                  }
                  MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Hyprland.dispatch('hl.dsp.focus({ workspace = "' + tileRect.modelData.id + '" })')
                  }
                }
              }
            }
          }
        }

        // --------------------------------------------------- right ear: span
        // Clock at the left edge of the right ear, weather at the right edge
        // of the right ear, battery in the middle, equidistant (equal gaps
        // between clock-battery and battery-weather), spanning the entirety of
        // the right ear (from notch edge + leftPadding to screen edge - leftPadding).
        Item {
          id: rightIsland
          readonly property real earLeft: window.width - 2 * window.ears.leftCenter + root.leftPadding
          readonly property real earRight: window.width - root.leftPadding
          x: Math.round(earLeft)
          y: root.islandGap + root.primaryNudge
          width: Math.max(0, Math.round(earRight - earLeft))
          height: root.islandHeight
          readonly property real spanGap: Math.max(0, (width - clockLabel.implicitWidth - (batteryLabel.visible ? batteryLabel.implicitWidth : 0) - (weatherItem.visible ? weatherItem.implicitWidth : 0)) / 2)

          // Time, at the left edge of the right ear. Click: calendar.
          Label {
            id: clockLabel
            x: 0
            height: root.islandHeight
            verticalAlignment: Text.AlignVCenter
            font.pixelSize: root.primaryText
            font.weight: root.primaryWeight
            anchors.verticalCenterOffset: root.inkOffset
            color: Util.alpha(root.ink, root.primaryAlpha)
            text: root.clockText(clock.date)
            Tap { target: "omarchy.clock" }
            Hint { text: "C" }
          }

          // Battery: the number only, equidistant between clock and weather.
          // Accent while plugged in, neutral on battery, amber at battery.low
          // and red at battery.critical.
          Label {
            id: batteryLabel
            x: Math.round(clockLabel.implicitWidth + rightIsland.spanGap)
            visible: root.batteryPercent >= 0
            font.pixelSize: root.primaryText
            font.weight: root.primaryWeight
            anchors.verticalCenterOffset: root.inkOffset
            text: Math.max(0, root.batteryPercent) + "%"
            readonly property color tone: root.pluggedIn ? root.accent
              : root.batteryPercent <= root.batteryCritical ? root.urgent
              : root.batteryPercent <= root.batteryLow ? root.lowTone
              : root.ink
            color: Util.alpha(tone, root.primaryAlpha)
            Tap { target: "omarchy.power" }
            Hint { text: "B" }
            Sparks { running: root.charging && window.visible; onFired: { root.sparks++; root.sparkSides = sides } }
          }

          // Weather, icon only, at the right edge of the right ear, its art
          // the time's height and centred like the text. Fresh / stale (dim) /
          // offline (dim + mark).
          Item {
            id: weatherItem
            x: Math.round(rightIsland.width - implicitWidth)
            anchors.verticalCenter: parent.verticalCenter
            implicitWidth: weatherGlyph.width + (offlineMark.visible ? offlineMark.implicitWidth : 0)
            implicitHeight: weatherGlyph.height
            visible: root.weatherIcon !== ""
            WeatherIcon {
              id: weatherGlyph
              key: root.weatherIcon
              // Visible art at primary.art-height (22).
              artHeight: root.weatherArtHeight
              color: root.quiet
              opacity: weatherStaleness.state === "fresh" ? 1 : 0.5
            }
            Label {
              id: offlineMark
              anchors.verticalCenter: undefined
              x: weatherGlyph.width
              visible: weatherStaleness.state === "offline"
              text: "·"
              color: root.urgent
            }
            Tap { target: "omarchy.weather" }
            Hint { text: "W" }
          }

          // Contextual lights: only while on.
          Row {
            anchors.right: weatherItem.left
            anchors.rightMargin: 12
            anchors.verticalCenter: parent.verticalCenter
            spacing: 8
            Light { on: root.remoteActive; text: "󰢹"; color: root.urgent }
            Light {
              on: root.recording; text: "󰻂"; color: root.urgent
              MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: Quickshell.execDetached(["omarchy-capture-screenrecording", "--stop-recording"])
              }
            }
          }
        }

        // ------------------------------------------------ far left of the ear: tray
        // The leftmost thing on the bar, at island.left-padding, so its x
        // position, and the drop-down tray under it, stays fixed when the
        // workspaces island on the right of the ear grows or shrinks.
        // Primary tray icons out: Wi-Fi (N), Bluetooth (T), sound / audio, mic (M).
        Island {
          id: statusIsland
          x: root.leftPadding
          y: root.islandGap
          height: root.islandHeight
          padding: 0
          gap: root.statusSpacing
          HoverHandler { onHoveredChanged: root.hoverTray = hovered }

          StatusLight {
            target: "omarchy.network"
            text: root.netIcon
            color: root.netState === "down" ? root.urgent : root.quiet
            dim: root.netState === "off" ? 0.45 : 1
            Hint { text: "N"; line: statusIsland.height }
          }
          StatusLight {
            target: "omarchy.bluetooth"
            text: root.btIcon
            color: root.btConnected ? root.accent : root.quiet
            dim: root.btOn ? 1 : 0.45
            Hint { text: "T"; line: statusIsland.height }
          }
          Hosts {
            anchors.verticalCenter: parent.verticalCenter
            shown: true
            size: root.levelHeight
            spacing: 0
            ids: root.primaryWidgetIds
          }
          StatusLight {
            text: root.micMuted ? "󰍭" : "󰍬"
            color: root.micInUse ? root.accent : root.quiet
            dim: root.micInUse ? 1 : 0.45
            onTapped: { var mic = root.hosts["omarchy.microphone"]; if (mic && mic.toggleMute) mic.toggleMute() }
            Hint { text: "M"; line: statusIsland.height }
            // Leader hint Q sits on the tray island so Super+D shows Q for the sliding tray.
            Text {
              visible: root.showHints && root.leaderActive
              x: parent.width + 6
              y: Math.round((statusIsland.height + parent.height) / 2 - height + root.hintNudge)
              z: 10
              text: "Q"
              color: root.accent
              font.family: root.fontFamily
              font.pixelSize: root.hintSize
              font.features: { "tnum": 1 }
            }
          }
        }

        // ------------------------------------------------------- sliding tray
        // All other tray icons hidden at rest: inventory widgets (Superwhisper,
        // Omapop, FX, scratchpad, Matrix Screens, Monitor, Tricky Tiles,
        // jimmy.menu), agents / AI mark (A), and quick tiles (Stay Awake,
        // Silence, Reminder, Locus). Solid black matching the bar, no border,
        // same element size, sliding out downward below the tray island, its
        // left edge on the island's (the island is at the screen's left).
        Item {
          id: slidingTray
          x: Math.round(statusIsland.x)
          y: root.barHeight
          width: slidingTrayRow.implicitWidth + 2 * root.bandSpacing
          height: root.quickOpen ? root.barHeight : 0
          clip: true
          opacity: root.quickOpen ? 1 : 0
          Behavior on height { NumberAnimation { duration: root.quickSlideMs; easing.type: Easing.OutCubic } }
          Behavior on opacity { NumberAnimation { duration: root.quickSlideMs } }
          HoverHandler { onHoveredChanged: root.hoverSlidingTray = hovered }


          Row {
            id: slidingTrayRow
            x: root.bandSpacing
            anchors.verticalCenter: parent.verticalCenter
            spacing: root.bandSpacing

            Hosts {
              anchors.verticalCenter: parent.verticalCenter
              shown: true
              size: root.levelHeight
              spacing: root.bandWidgetSpacing
              ids: root.inventoryIds
            }

            // Agents / AI mark
            StatusLight {
              target: "omarchy.agents"
              text: "\udb81\ude74"
              color: root.quiet
              dim: 0.6
              onTapped: root.closeQuick()
              Rectangle {
                visible: root.quickOpen && root.quickKeyboard && root.quickCurrentKey === "omarchy.agents"
                anchors.centerIn: parent
                width: parent.width + 8
                height: parent.height - 4
                radius: root.islandRadius - 4
                color: "transparent"
                border.width: 1
                border.color: root.accent
              }
              Hint { text: "A"; line: root.barHeight }
            }

            // Quick tiles: Stay Awake, Silence Notifications, SetReminder, Locus
            StatusLight {
              text: "\udb80\udd76"
              color: root.stayAwake ? root.accent : root.quiet
              dim: root.stayAwake ? 1 : 0.45
              onTapped: { root.toggleStayAwake(); root.closeQuick() }
              Rectangle {
                visible: root.quickOpen && root.quickKeyboard && root.quickCurrentKey === "stay"
                anchors.centerIn: parent
                width: parent.width + 8
                height: parent.height - 4
                radius: root.islandRadius - 4
                color: "transparent"
                border.width: 1
                border.color: root.accent
              }
            }
            StatusLight {
              text: "\udb80\udc9b"
              color: root.silenced ? root.accent : root.quiet
              dim: root.silenced ? 1 : 0.45
              onTapped: { root.toggleSilence(); root.closeQuick() }
              Rectangle {
                visible: root.quickOpen && root.quickKeyboard && root.quickCurrentKey === "silence"
                anchors.centerIn: parent
                width: parent.width + 8
                height: parent.height - 4
                radius: root.islandRadius - 4
                color: "transparent"
                border.width: 1
                border.color: root.accent
              }
            }
            StatusLight {
              text: "\udb80\udc20"
              color: root.quiet
              dim: 0.45
              onTapped: {
                root.closeQuick()
                Quickshell.execDetached(["omarchy-shell", "shell", "summon", "jimmy.reminders", "{}"])
              }
              Rectangle {
                visible: root.quickOpen && root.quickKeyboard && root.quickCurrentKey === "reminder"
                anchors.centerIn: parent
                width: parent.width + 8
                height: parent.height - 4
                radius: root.islandRadius - 4
                color: "transparent"
                border.width: 1
                border.color: root.accent
              }
            }
            StatusLight {
              text: "\udb81\udd94"
              color: root.quiet
              dim: 0.45
              onTapped: {
                root.closeQuick()
                root.toggleBarWidget("io.github.cwilliams5.locus")
              }
              Rectangle {
                visible: root.quickOpen && root.quickKeyboard && root.quickCurrentKey === "locus"
                anchors.centerIn: parent
                width: parent.width + 8
                height: parent.height - 4
                radius: root.islandRadius - 4
                color: "transparent"
                border.width: 1
                border.color: root.accent
              }
            }
          }
        }
        // Publish the islands' live centres for the toasts, notifications
        // and cards that hang from them (jimmy.shared/BarLayout).
        Binding { target: BarLayout; property: "rightCenter"; value: rightIsland.x + rightIsland.width / 2 }
        Binding { target: BarLayout; property: "leftCenter"; value: statusIsland.x + statusIsland.width / 2 }
        // Where the bar is, so what hangs from it grows downward from the top bar.
        Binding { target: BarLayout; property: "bottom"; value: false }
        Binding { target: BarLayout; property: "depth"; value: root.barHeight }
        Binding { target: BarLayout; property: "inset"; value: root.islandGap }
        Binding {
          target: root
          property: "band"
          value: ({
            workspacesX: Math.round(workspaceIsland.x),
            workspacesWidth: Math.round(workspaceIsland.width),
            workspaces: screenScope.workspaces.map(function(ws) { return { slot: ws.slot, active: ws.active, windows: ws.windows, dots: Math.min(3, ws.windows), plus: ws.windows > 3 } }),
            trayX: Math.round(statusIsland.x),
            trayRight: Math.round(statusIsland.x + statusIsland.width),
            trayWidth: Math.round(statusIsland.width),
            slidingX: Math.round(slidingTray.x),
            slidingWidth: Math.round(slidingTray.width),
            rightEarX: Math.round(rightIsland.x),
            rightEarWidth: Math.round(rightIsland.width),
            rightSpanGap: Math.round(rightIsland.spanGap * 10) / 10,
            clockX: Math.round(rightIsland.x + clockLabel.x),
            clockWidth: Math.round(clockLabel.implicitWidth),
            batteryX: Math.round(rightIsland.x + batteryLabel.x),
            batteryWidth: Math.round(batteryLabel.implicitWidth),
            weatherX: Math.round(rightIsland.x + weatherItem.x),
            weatherWidth: Math.round(weatherItem.implicitWidth),
            ruleGray: root.ruleGray,
            ruleScallop: slidingTray.height > 0.5 ? { x0: Math.round(slidingTray.x), y1: Math.round(root.barHeight + slidingTray.height), x1: Math.round(slidingTray.x + slidingTray.width), sweep: root.scallopSweep } : null,
            room: Math.round(2 * window.ears.leftCenter - 2 * root.leftPadding)
          })
        }

        // Hosted stock panel widgets: invisible, under the island that holds
        // their element, so a panel drops from the island its icon lives in.
        Hosts {
          x: Math.round(window.ears.rightCenter)
          ids: root.rightHostIds
        }
        Hosts {
          x: Math.round(statusIsland.x + statusIsland.width / 2)
          ids: root.statusHostIds
        }
      }
    }
  }

  // A home for hosted stock bar widgets. Hidden (default): invisible, 1px,
  // so their panels drop from its x (one under the right ear, one under the
  // status lights). Shown: the widgets draw themselves in a row at size.
  component Hosts: Row {
    id: hostRow
    property var ids: []
    property bool shown: false
    property int size: root.barHeight
    height: size
    spacing: 0
    opacity: shown ? 1 : 0
    enabled: shown
    Repeater {
      model: hostRow.ids
      Item {
        required property string modelData
        width: hostRow.shown ? (loader.item ? loader.item.implicitWidth : 0) : 1
        height: hostRow.size
        Loader {
          id: loader
          anchors.fill: parent
          active: !!root.barWidgetRegistry && !!root.barWidgetRegistry.widgets[modelData]
          sourceComponent: active ? root.barWidgetRegistry.widgets[modelData].component : null
          onLoaded: {
            if ("bar" in item) item.bar = root.apiFor(modelData, hostRow.size)
            if ("moduleName" in item) item.moduleName = modelData
            if ("settings" in item) item.settings = root.entrySettings(modelData)
            if (modelData === root.weatherId) root.weatherLoader = root.loaderIn(item)
            if (item && item.openedChanged && root.inventoryIds.indexOf(modelData) >= 0) {
              item.openedChanged.connect(function() { if (item.opened) root.closeQuick() })
            }
            var next = Object.assign({}, root.hosts)
            next[modelData] = item
            if (modelData === root.weatherId) next["omarchy.weather"] = item
            root.hosts = next
          }
        }
        Rectangle {
          visible: hostRow.shown && root.quickOpen && root.quickKeyboard && root.quickCurrentKey === modelData
          anchors.centerIn: parent
          width: parent.width + 4
          height: parent.height - 4
          radius: root.islandRadius - 4
          color: "transparent"
          border.width: 1
          border.color: root.accent
        }
      }
    }
  }
}
