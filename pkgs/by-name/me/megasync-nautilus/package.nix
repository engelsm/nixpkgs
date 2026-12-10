{
  lib,
  stdenv,
  cmake,
  pkg-config,
  glib,
  nautilus,
  megasync,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "megasync-nautilus";
  inherit (megasync) version src;

  sourceRoot = "${finalAttrs.src.name}/src/MEGAShellExtNautilus";

  strictDeps = true;

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    glib
    nautilus
  ];

  env.PKG_CONFIG_LIBNAUTILUS_EXTENSION_4_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-4";

  meta = {
    description = "MEGA Desktop App extension for Nautilus";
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
