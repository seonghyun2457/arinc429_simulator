import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

import QmlFlightInstruments

Window {
    visible: true
    width: 800; height: 600

    PropellerGauge { radius: 150; rpm: pfd.rpm }
}
