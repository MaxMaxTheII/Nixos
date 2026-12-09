{ pkgs, ... }:

let
  qtDeclarative = pkgs.kdePackages.qtdeclarative;
  quickshell = pkgs.quickshell;
in
{
  home.packages = [
    qtDeclarative
    quickshell
  ];

  home.sessionVariables = {
    QML_IMPORT_PATH =
      "${qtDeclarative}/lib/qt-6/qml:${quickshell}/lib/qt-6/qml";

    QML2_IMPORT_PATH =
      "${qtDeclarative}/lib/qt-6/qml:${quickshell}/lib/qt-6/qml";

    QMLLS_BUILD_DIRS =
      "${qtDeclarative}/lib/qt-6/qml:${quickshell}/lib/qt-6/qml";
  };
}

