{ self, inputs, ... }: {
    perSystem = { pkgs, ... }: {
        packages.bat = inputs.wrapper-modules.wrappers.bat.wrap {
            inherit pkgs;
            imports = [ self.wrappersModules.bat ];
        };
    };
    
    flake.wrappersModules.bat = { ... }: {
        settings.theme = "gruvbox-dark";
    };
}
