{
  lib,
  stdenv,
  cmake,
  kdePackages,
  megasync,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "megasync-dolphin";
  inherit (megasync) version src;

  sourceRoot = "${finalAttrs.src.name}/src/MEGAShellExtDolphin";

  strictDeps = true;

  nativeBuildInputs = [
    cmake
    kdePackages.extra-cmake-modules
  ];

  buildInputs = [
    kdePackages.qtbase
    kdePackages.kio
  ];

  cmakeFlags = [
    (lib.cmakeFeature "KF_VER" "6")
    (lib.cmakeFeature "Qt_VER" "6")
  ];

  dontWrapQtApps = true;

  meta = {
    description = "MEGA Desktop App extension for Dolphin";
    homepage = "https://mega.io/desktop";
    downloadPage = "https://github.com/meganz/MEGAsync";
    changelog = "https://github.com/meganz/MEGAsync/releases/tag/v${finalAttrs.version}_Linux";
    license = lib.licenses.unfreeRedistributable;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [
      engelsm
    ];
  };
})
