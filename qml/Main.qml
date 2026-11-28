import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

import QmlFlightInstruments

Window {
    id: window
    visible: true
    width: Screen.width * 0.9
    height: Screen.height * 0.6
    visibility: Window.Maximized
    color: "#ffffff"

    // EADI + EHSI: use the width left after the gauges.
    // 32 = margins, 2 × 24 = RowLayout spacing between the three items
    property real pfdScale: Math.min((height - 32) / 310, (width - 32 - 2 * 24 - gaugesWidth) / 620)

    // Engine gauges: 2 rows * 3 columns
    // Sized to fit the height but never wider than 45% of the window
    property real gaugeSpacing: 12
    property real gaugeRadius: Math.min((height - 32 - gaugeSpacing) / 2 / 2, (width * 0.45 - 2 * gaugeSpacing) / 3 / 2)
    property real gaugesWidth: 3 * (2 * gaugeRadius) + 2 * gaugeSpacing

    RowLayout {
        anchors.centerIn: parent
        spacing: 24

        // EADI
        Rectangle {
            Layout.preferredWidth: 310 * window.pfdScale
            Layout.preferredHeight: 310 * window.pfdScale
            radius: 6 * window.pfdScale
            color: "#000000"

            ElectronicAttitudeDirectionIndicator {
                anchors.centerIn: parent
                scale: window.pfdScale
                scaleRatio: window.pfdScale

                adi.angleOfAttack: efis.electronicAttitudeDirectorIndicator.angleOfAttack
                adi.sideSlipAngle: efis.electronicAttitudeDirectorIndicator.sideSlipAngle
                adi.roll: efis.electronicAttitudeDirectorIndicator.attitudeIndicator.roll
                adi.pitch: efis.electronicAttitudeDirectorIndicator.attitudeIndicator.pitch
                adi.slipSkid: efis.electronicAttitudeDirectorIndicator.turnCoordinator.slipSkid
                adi.turnRate: efis.electronicAttitudeDirectorIndicator.turnCoordinator.turnRate
                adi.dotH: efis.electronicAttitudeDirectorIndicator.dotH
                adi.dotV: efis.electronicAttitudeDirectorIndicator.dotV
                adi.fdPitch: efis.electronicAttitudeDirectorIndicator.fdPitch
                adi.fdRoll: efis.electronicAttitudeDirectorIndicator.fdRoll
                adi.dotHVisible: efis.electronicAttitudeDirectorIndicator.dotHVisible
                adi.dotVVisible: efis.electronicAttitudeDirectorIndicator.dotVVisible
                adi.fdVisible: efis.electronicAttitudeDirectorIndicator.fdVisible
                adi.stallVisible: efis.electronicAttitudeDirectorIndicator.stallVisible

                asi.airspeed: efis.electronicAttitudeDirectorIndicator.airspeedIndicator.airspeed
                asi.bugValue: efis.electronicAttitudeDirectorIndicator.airspeedIndicator.airspeedBug

                alt.altitude: efis.electronicAttitudeDirectorIndicator.altimeter.altitude
                alt.bugValue: efis.electronicAttitudeDirectorIndicator.altimeter.altitudeBug

                hsi.heading: efis.electronicAttitudeDirectorIndicator.headingIndicator.heading
                hsi.bugValue: efis.electronicAttitudeDirectorIndicator.headingIndicator.headingBug

                vsi.climbRate: efis.electronicAttitudeDirectorIndicator.verticalSpeedIndicator.climbRate

                labels.airspeedBug: efis.electronicAttitudeDirectorIndicator.airspeedIndicator.airspeedBug
                labels.machNumber: efis.electronicAttitudeDirectorIndicator.airspeedIndicator.machNumber
                labels.altitudeBug: efis.electronicAttitudeDirectorIndicator.altimeter.altitudeBug
                labels.pressure: efis.electronicAttitudeDirectorIndicator.altimeter.pressure
                // labels.pressureMode: efis.pressureMode
                // labels.flightMode: efis.flightMode
                // labels.speedMode: efis.speedMode
                // labels.lnav: efis.lateralNavigationMode
                // labels.vnav: efis.verticalNavigationMode
            }
        }

        // EHSI
        Rectangle {
            Layout.preferredWidth: 310 * window.pfdScale
            Layout.preferredHeight: 310 * window.pfdScale
            radius: 6 * window.pfdScale
            color: "#000000"

            ElectronicHorizontalSituationIndicator {
                anchors.centerIn: parent
                scale: window.pfdScale


                heading: efis.electronicHorizontalSituationIndicator.headingIndicator.heading
                course: efis.electronicHorizontalSituationIndicator.course
                bearing: efis.electronicHorizontalSituationIndicator.bearing
                deviation: efis.electronicHorizontalSituationIndicator.deviation
                headingBug: efis.electronicHorizontalSituationIndicator.headingIndicator.headingBug
                distance: efis.electronicHorizontalSituationIndicator.distance
                // cdiMode: efis.electronicHorizontalSituationIndicator.courseDeviationIndicatorMode
            }
        }

        // Engine gauges
        /*
        GridLayout {
            Layout.alignment: Qt.AlignVCenter
            columns: 3
            rowSpacing: window.gaugeSpacing
            columnSpacing: window.gaugeSpacing

            PropellerGauge {
                radius: window.gaugeRadius
                rpm: pfd.rpm
                Layout.preferredWidth: 2 * radius
                Layout.preferredHeight: 2 * radius
            }

            TankGauge {
                radius: window.gaugeRadius
                leftTankFuel: pfd.leftTankFuel
                rightTankFuel: pfd.rightTankFuel
                Layout.preferredWidth: 2 * radius
                Layout.preferredHeight: 2 * radius
            }

            EgtFuelFlowGauge {
                radius: window.gaugeRadius
                egt: pfd.egt
                fuelFlow: pfd.fuelFlow
                Layout.preferredWidth: 2 * radius
                Layout.preferredHeight: 2 * radius
            }

            VacAmpGauge {
                radius: window.gaugeRadius
                vac: pfd.vac
                amp: pfd.amp
                Layout.preferredWidth: 2 * radius
                Layout.preferredHeight: 2 * radius
            }

            TemperaturePressureGauge {
                radius: window.gaugeRadius
                engineTemperature: pfd.engineTemperature
                enginePressure: pfd.enginePressure
                Layout.preferredWidth: 2 * radius
                Layout.preferredHeight: 2 * radius
            }
        }
        */
    }

}
