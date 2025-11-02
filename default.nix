let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-unstable";
  pkgs = import nixpkgs {
    crossSystem =
      let
        lib = (import <nixpkgs> { }).lib;
      in
      lib.recursiveUpdate (lib.systems.elaborate "x86_64-w64-mingw32") {
        # rustc.config = "x86_64-win7-windows-gnu"; # might not be needed
        useLLVM = true; # no gcc. We need llvm for rust anyways, so might as well do everything with llvm.
      };
  };
in
{
  rust4win7 = pkgs.callPackage ./package.nix { };
}
