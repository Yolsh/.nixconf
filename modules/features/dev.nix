{ self, ... }: {
    flake.nixosModules.dev = { pkgs, ... }: let
        texlive = pkgs.texliveFull.override {
            python3 = pkgs.python313;
        };
    in {
        environment.systemPackages = [
            pkgs.devenv
            pkgs.github-cli
            (texlive.combine {
                inherit (texlive) scheme-full;
                inherit (texlive) minted;
            })
            pkgs.zathura
        ];
    };
}
