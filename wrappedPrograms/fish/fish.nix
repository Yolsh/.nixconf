{ self, inputs, ... }: {
    perSystem = { pkgs, ... }: {
        packages.fish = inputs.wrapper-modules.wrappers.fish.wrap {
            inherit pkgs;
            imports = [ self.wrappersModules.fish ];
        };
    };

    flake.wrappersModules.fish = {
        configFile.content = (builtins.readFile ./config.fish);
    };
}
