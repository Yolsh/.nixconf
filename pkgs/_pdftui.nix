{ lib, rustPlatform, fetchFromGitHub, pkg-config, fontconfig, clang }: rustPlatform.buildRustPackage {
    pname = "pdftui";
    version = "unstable-2026-11-13";

    src = fetchFromGitHub {
        owner = "tofunori";
        repo = "pdftui";
        rev = "main";
        hash = lib.fakeHash;
        fetchSubmodules = true;
    };

    cargoHash = lib.fakeHash;

    nativeBuildInputs = [
        pkg-config
        clang
    ];

    buildInputs = [
        fontconfig
    ];

    meta = {
        description = "Terminal PDF viewer with SyncTeX support";
        homepage = "https://github.com/tofunori/pdftui";
        license = lib.licenses.agpl3Only;
        platforms = lib.platforms.linux;
    };
}
