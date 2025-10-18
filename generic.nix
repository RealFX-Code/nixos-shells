{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  
  name = "Generic dev-shell";

  buildInputs = with pkgs; [
    meson
    ninja
    gnumake
    perl
    pkg-config
    ncurses
    flex
    bison
    cmake
    
    # Compilers
    libclang
    libgcc
  ];
}

