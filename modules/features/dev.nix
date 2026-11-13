{ self, ... }: {
    flake.nixosModules.dev = { pkgs, ... }: {
        environment.systemPackages = [
            pkgs.devenv
            pkgs.github-cli
            pkgs.zathura
        ];
    };
}
