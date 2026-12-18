{ pkgs, ... }:

{
  home.packages = with pkgs; [
    (texliveSmall.withPackages (ps: with ps; [
      collection-latexextra
      collection-mathscience
      amsmath
      physics
      latexmk
    ]))
    coreutils
    gnused
  ];
}
