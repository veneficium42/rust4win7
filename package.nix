{
  lib,
  rustPlatform,
  pkg-config,
  writableTmpDirAsHomeHook,
  ninja,
  cmake,
  clang,
  openssl,
  libclang,
}:
rustPlatform.buildRustPackage {
  pname = "rust4win7";
  version = "0.0.1";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = ./.;
  };

  cargoLock = {
    lockFile = ./Cargo.lock;
  };

  nativeBuildInputs = [
    writableTmpDirAsHomeHook

    cmake
    clang
    ninja
    pkg-config
  ];

  buildInputs = [
    openssl
    libclang
  ];

  meta = {
    description = "shit";
    homepage = "fuck do i put";
    changelog = "no";
    license = with lib.licenses; [
      mit
    ];
    platforms = lib.platforms.all;
  };
}
