#include <QApplication>

#include "mainwindow.h"

auto main(int argc, char *argv[]) -> int {
    QApplication a(argc, argv);

    // QTextCodec::setCodecForTr(QTextCodec::codecForName("UTF-8"));



    MainWindow w;
    w.show();

    return a.exec();
}
