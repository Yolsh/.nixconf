{ self, inputs, ... }: {
    perSystem = { pkgs, ... }: {
        packages.ghostty = (inputs.wrappers.wrapperModules.ghostty.apply {
            inherit pkgs;
            imports = [ self.wrappersModules.ghostty ];
        }).wrapper;
    };

    flake.nixosModules.ghostty = { pkgs, lib, ... }: {
        programs.ghostty = {
            enable = true;
            package = self.packages.${pkgs.stdenv.hostPlatform.system}.ghostty;
        };
    };

    flake.wrappersModules.ghostty = { config, lib, ... }: {
        options.shell = lib.mkOption {
            type = lib.types.str;
            default = "";
        };
        config = {
            settings = {
                font-family = "JetBrainsMono Nerd Font";
                theme = "Gruvbox Dark";
                command = config.shell;
            };
        };
    };
}
