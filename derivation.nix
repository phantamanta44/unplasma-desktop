{
  lib,
  stdenv,
  fetchFromGitHub,
  pkg-config,
  cmake,
  ninja,
  qt6,
  kdePackages,
  unplasma-workspace
}:
let
  version = "6.3.6";
in stdenv.mkDerivation {
  pname = "unplasma-desktop";
  inherit version;

  src = fetchFromGitHub {
    owner = "KDE";
    repo = "plasma-desktop";
    rev = "v${version}";
    hash = "sha256-KixJ5aBCl9AkDeg6P4lf5mUNgxWIifzwawOK1wf6cCk=";
  };

  # TODO this should probably be a patch file
  postPatch = ''
    cp -r ${./patches}/* ./
  '';

  outputs = [
    "out"
  ];

  nativeBuildInputs = [
    pkg-config
    cmake
#     ninja
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    qt6.qtbase
  ] ++ (with kdePackages; [
    # nothing
  ]);

  propagatedBuildInputs = with kdePackages; [
    extra-cmake-modules
    kirigami
    unplasma-workspace
  ];
  strictDeps = true;

  dontFixCmake = true;
  cmakeFlags = [ "-DQT_MAJOR_VERSION=6" ];

  separateDebugInfo = true;

  env.LANG = "C.UTF-8";

  meta = {
    description = "Selected components of plasma-desktop";
    homepage = "https://invent.kde.org/plasma/plasma-desktop";
    license = [
      "BSD-2-Clause"
      "BSD-3-Clause"
      "CC0-1.0"
      "GPL-2.0-only"
      "GPL-2.0-or-later"
      "GPL-3.0-only"
      "LGPL-2.0-only"
      "LGPL-2.0-or-later"
      "LGPL-2.1-only"
      "LGPL-2.1-or-later"
      "LGPL-3.0-only"
      "LicenseRef-KDE-Accepted-GPL"
      "LicenseRef-KDE-Accepted-LGPL"
      "MIT"
    ];
    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
  };
}
