{
  lib,
  stdenv,
  cmake,
  pkg-config,
  glib,
  gtk3,
  thunar,
  megasync,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "megasync-thunar";
  inherit (megasync) version src;

  sourceRoot = "${finalAttrs.src.name}/src/MEGAShellExtThunar";

  strictDeps = true;

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    glib
    gtk3
    thunar
  ];

  env.PKG_CONFIG_THUNARX_3_EXTENSIONSDIR = "${placeholder "out"}/lib/thunarx-3";

  meta = {
    description = "MEGA Desktop App extension for Thunar";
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
