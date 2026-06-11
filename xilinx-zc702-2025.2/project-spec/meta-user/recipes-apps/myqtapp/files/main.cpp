#include <QApplication>
#include "mainwindow.h"

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);

    MainWindow w;
    w.setWindowTitle("Z-Pi HDMI Demo");
    w.showFullScreen();

    return app.exec();
}
