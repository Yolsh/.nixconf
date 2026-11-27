{ self, inputs, ... }: {
    perSystem = { pkgs, ... }: {
        packages.bat = inputs.wrapper-modules.wrappers.bat.wrap {
            inherit pkgs;
            imports = [ self.wrappersModules.bat ];
        };
    };
    
    flake.nixosModules.bat = { pkgs, lib, ... }: {
        programs.bat = {
            enable = true;
            package = self.packages.${pkgs.stdenv.hostPlatform.system}.bat;
        };
    };
    flake.wrappersModules.bat = { ... }: {
        settings.theme = "gruvbox-dark";
    };
}
