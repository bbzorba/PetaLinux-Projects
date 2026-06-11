#include "mainwindow.h"
#include <QLabel>
#include <QVBoxLayout>
#include <QWidget>

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
{
    QWidget *central = new QWidget(this);
    QVBoxLayout *layout = new QVBoxLayout(central);

    QLabel *label = new QLabel("Hello from Z-Pi HDMI!", central);
    label->setAlignment(Qt::AlignCenter);
    label->setStyleSheet("font-size: 48px; color: white; background: black;");

    layout->addWidget(label);
    setCentralWidget(central);
}
