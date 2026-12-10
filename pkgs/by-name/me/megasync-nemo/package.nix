{
  lib,
  stdenv,
  cmake,
  pkg-config,
  glib,
  gtk3,
  nemo,
  megasync,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "megasync-nemo";
  inherit (megasync) version src;

  sourceRoot = "${finalAttrs.src.name}/src/MEGAShellExtNemo";

  strictDeps = true;

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    glib
    gtk3
    nemo
  ];

  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace-fail 'set(FINAL_EXT_PATH "''${DESKTOP_DESTDIR}''${RELATIVE_EXTENSIONS_PATH}")' 'set(FINAL_EXT_PATH "${placeholder "out"}/${nemo.extensiondir}")' \
      --replace-fail 'set(HICOLOR "''${DESKTOP_DESTDIR}/share/icons/hicolor")' 'set(HICOLOR "share/icons/hicolor")'
  '';

  cmakeFlags = [
    (lib.cmakeBool "no_desktop" true)
  ];

  meta = {
    description = "MEGA Desktop App extension for Nemo";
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
