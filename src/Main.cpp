#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QFontDatabase>

#include "PrimaryFlightData.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // Fonts first, so no QML text is created before they exist
    QFontDatabase::addApplicationFont(":/Resources/Fonts/CenturyGothic.ttf");
    QFontDatabase::addApplicationFont(":/Resources/Fonts/Courier Std Bold.otf");


    PrimaryFlightData pfd;
    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty("pfd", &pfd);
    engine.loadFromModule("arinc429_simulator", "Main");

    if (engine.rootObjects().isEmpty()) {
        return -1;
    }

    //QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed, &app, []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);
    //engine.loadFromModule("arinc429_simulator", "Main");

    return QGuiApplication::exec();
}
