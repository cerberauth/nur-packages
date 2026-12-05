{
  pkgs ? import <nixpkgs> { },
}:
let
  names = builtins.attrNames (pkgs.lib.filterAttrs (_: type: type == "directory") (builtins.readDir ./pkgs));
in
pkgs.lib.genAttrs names (name: pkgs.callPackage (./pkgs + "/${name}") { })
