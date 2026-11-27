{ self, inputs, lib, ... }: {
    perSystem = { pkgs, self', ... }: {
        packages.editor = (inputs.wrappers.lib.wrapModule ({
            inherit pkgs;
            package = self'.packages.neovim;
            extraPackages = [
                self'.packages.tmux
            ];
        })).wrapper;

        packages.terminal = (inputs.wrappers.wrapperModules.ghostty.apply {
            inherit pkgs;
            imports = [ self.wrappersModules.ghostty ];
            shell = lib.getExe self'.packages.shell;
        }).wrapper;

        packages.shell = inputs.wrappers.lib.wrapPackage {
            inherit pkgs;
            package = self'.packages.fish;
            runtimeInputs = [
                self'.packages.editor
                self'.packages.bat
                self'.packages.eza
                self'.packages.fzf
                self'.packages.starship
                pkgs.unzip
                pkgs.ripgrep
                pkgs.zoxide
            ];
        };
    };
}
