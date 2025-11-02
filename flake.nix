{
  description = "i dont know what I'm doing";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay.url = "github:oxalica/rust-overlay";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      nixpkgs,
      rust-overlay,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        overlays = [ (import rust-overlay) ];

        pkgs = import nixpkgs {
          inherit system overlays;
        };
      in
      {
        devShells.default = pkgs.mkShell rec {

          packages = with pkgs; [
            cargo-bloat
            upx
          ];

          nativeBuildInputs = with pkgs; [
            cmake
            clang
            ninja
            pkg-config

            (rust-bin.selectLatestNightlyWith (
              toolchain:
              toolchain.default.override {
                extensions = [ "rust-src" ];
              }
            ))

          ];

          buildInputs = with pkgs; [
            openssl
            libclang
          ];

          LD_LIBRARY_PATH = "${(pkgs.lib.makeLibraryPath buildInputs)}";
        };
      }
    );
}
