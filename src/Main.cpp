#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QFontDatabase>

#include "ElectronicFlightInstrumentSystem.h"
int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // Fonts first, so no QML text is created before they exist
    QFontDatabase::addApplicationFont(":/Resources/Fonts/CenturyGothic.ttf");
    QFontDatabase::addApplicationFont(":/Resources/Fonts/Courier Std Bold.otf");


    ElectronicFlightInstrumentSystem efis;
    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty("efis", &efis);
    engine.loadFromModule("arinc429_simulator", "Main");

    if (engine.rootObjects().isEmpty()) {
        return -1;
    }
    efis.getElectronicAttitudeDirectorIndicator()->getAttitudeIndicator()->setPitch(30);
    efis.getElectronicAttitudeDirectorIndicator()->getAttitudeIndicator()->setRoll(10);

    //QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed, &app, []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);
    //engine.loadFromModule("arinc429_simulator", "Main");

    return QGuiApplication::exec();
}
