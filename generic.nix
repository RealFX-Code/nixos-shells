{ pkgs ? import <nixpkgs> {} }:

let
  # choose the target system
  cross = pkgs.pkgsCross.aarch64-multiplatform;
in
pkgs.mkShell {
  name = "busybox-dev-shell";

  buildInputs = with pkgs; [
    libgcc
    meson
    ninja
    libclang   
    gnumake
    perl
    pkg-config
    ncurses
    flex
    bison
    cross.stdenv.cc
    cmake
  ];

  shellHook = ''
    export CFLAGS="-I${pkgs.ncurses.dev}/include -I${pkgs.ncurses.out}/include"
    export LDFLAGS="-L${pkgs.ncurses.out}/lib"
    export PKG_CONFIG_PATH="${pkgs.ncurses.dev}/lib/pkgconfig"
    export LIBRARY_PATH="${pkgs.ncurses.out}/lib"
  '';

}

