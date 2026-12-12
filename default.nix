{ lib
, stdenv
, autoreconfHook
, pkgconf
, gnumake
, ncurses
, gettext
, python3
, perl
, doxygen
, zlib
}:

stdenv.mkDerivation rec {
  pname = "izumi";
  version = lib.strings.trim (builtins.readFile ./.version);
  
  src = ./.;

  nativeBuildInputs = [
    autoreconfHook
    gnumake
    pkgconf
    gettext
    python3
    perl
    doxygen
  ];

  buildInputs = [
    ncurses
    zlib
  ];
  
  postPatch = ''
    autoreconf --install libizumi
    autoreconf --install izumi_tui
  '';
  
  buildTarget = "distcheck";
  
  meta = with lib; {
    description = "A multi-format instruction pipeline dump visualizer based on Konata";
    homepage = "https://github.com/Izumi-visualizer/Izumi/";
    license = licenses.gpl3Plus;
    platforms = platforms.all;
  };
}
