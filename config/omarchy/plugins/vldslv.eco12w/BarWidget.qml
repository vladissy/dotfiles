import QtQuick
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "vldslv.eco12w"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  property bool ecoActive: false
  property bool activating: false
  property bool popupOpen: false
  property real liveWatts: 0.0
  property string batteryStatus: ""
  property int onlineCores: 0
  property int maxMhz: 0
  property string cpuBoost: "1"
  property string platformProfile: "quiet"
  property string abmLevel: "0"
  property string dpmLevel: "auto"

  readonly property bool opened: popupOpen

  function close() {
    popupOpen = false
  }

  function refreshStatus() {
    if (!statusProc.running) statusProc.running = true
  }

  function activateEco() {
    if (ecoActive || activating) {
      refreshStatus()
      popupOpen = !popupOpen
      return
    }
    activating = true
    enableProc.running = true
  }

  function parseStatus(raw) {
    var line = String(raw || "").trim()
    if (!line) return
    var parts = line.split("\t")
    if (parts.length < 9) return
    if (parts[0] === "1") ecoActive = true
    var w = parseFloat(parts[1])
    liveWatts = isNaN(w) ? 0.0 : w
    batteryStatus = String(parts[2] || "").replace(/[<>]/g, "")
    var c = parseInt(parts[3], 10)
    onlineCores = isNaN(c) ? 0 : c
    var m = parseInt(parts[4], 10)
    maxMhz = isNaN(m) ? 0 : m
    cpuBoost = parts[5] === "0" ? "0" : "1"
    platformProfile = String(parts[6] || "").replace(/[<>]/g, "")
    abmLevel = String(parts[7] || "0").replace(/[<>]/g, "")
    dpmLevel = String(parts[8] || "auto").replace(/[<>]/g, "")
  }

  Commons.Translations {
    id: strings
    directory: Qt.resolvedUrl("i18n")
  }

  Process {
    id: statusProc
    command: ["/home/vldslv/.local/bin/omarchy-eco12w-status"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.parseStatus(text)
    }
  }

  Process {
    id: enableProc
    command: ["/home/vldslv/.local/bin/omarchy-eco12w-enable"]
    onExited: {
      root.activating = false
      root.refreshStatus()
    }
  }

  Timer {
    id: pollTimer
    interval: 5000
    repeat: true
    running: root.ecoActive || root.popupOpen
    onTriggered: root.refreshStatus()
  }

  Component.onCompleted: if (!ecoActive) refreshStatus()

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰾆"
    labelText: root.ecoActive
      ? (root.liveWatts > 0.05
          ? strings.t("badge.watts").arg(Commons.I18n.formatNumber(root.liveWatts, 1))
          : "ECO")
      : ""
    active: root.ecoActive
    dimmed: root.activating
    slotSize: Style.bar.statusSlot
    tooltipText: root.popupOpen ? "" : (
      root.activating
        ? strings.t("tooltip.activating")
        : (root.ecoActive
            ? strings.t("tooltip.on").arg(Commons.I18n.formatNumber(root.liveWatts, 1))
            : strings.t("tooltip.off"))
    )

    onPressed: function(mouseButton) {
      if (mouseButton === Qt.RightButton) {
        root.refreshStatus()
        root.popupOpen = !root.popupOpen
        return
      }
      if (mouseButton === Qt.LeftButton) {
        root.activateEco()
      }
    }
  }

  PopupCard {
    id: popup
    anchorItem: root
    bar: root.bar
    owner: root
    open: root.popupOpen
    contentWidth: popup.fittedContentWidth(Style.space(290))
    contentHeight: popup.fittedContentHeight(column.implicitHeight)

    Column {
      id: column
      width: parent.width
      spacing: Style.space(6)

      Text {
        textFormat: Text.PlainText
        text: strings.t("popup.title")
        color: Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.subtitle
        font.bold: true
      }

      Text {
        textFormat: Text.PlainText
        text: root.ecoActive ? strings.t("popup.locked") : strings.t("tooltip.off")
        color: root.ecoActive ? Commons.Color.urgent : Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        wrapMode: Text.WordWrap
        width: parent.width
      }

      Text {
        textFormat: Text.PlainText
        text: strings.t("popup.power")
          .arg(Commons.I18n.formatNumber(root.liveWatts, 1))
          .arg(root.batteryStatus)
        color: Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        wrapMode: Text.WordWrap
        width: parent.width
      }

      Text {
        textFormat: Text.PlainText
        text: strings.t("popup.cpu")
          .arg(Commons.I18n.formatNumber(root.onlineCores))
          .arg(Commons.I18n.formatNumber(root.maxMhz))
          .arg(root.cpuBoost === "0" ? strings.t("boost.off") : strings.t("boost.on"))
        color: Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        wrapMode: Text.WordWrap
        width: parent.width
      }

      Text {
        textFormat: Text.PlainText
        text: strings.t("popup.display")
          .arg(root.abmLevel)
          .arg(root.dpmLevel)
        color: Commons.Color.popups.text
        font.family: Style.font.family
        font.pixelSize: Style.font.body
        wrapMode: Text.WordWrap
        width: parent.width
      }

      Text {
        visible: root.ecoActive
        textFormat: Text.PlainText
        text: strings.t("popup.noDisable")
        color: Commons.Color.popups.dimmedText !== undefined ? Commons.Color.popups.dimmedText : Commons.Color.popups.text
        opacity: 0.75
        font.family: Style.font.family
        font.pixelSize: Style.font.caption !== undefined ? Style.font.caption : Style.font.body
        wrapMode: Text.WordWrap
        width: parent.width
      }
    }
  }
}
