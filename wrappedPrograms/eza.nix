{ self, inputs, ... }: {
    perSystem = { pkgs, ... }: {
        packages.eza = inputs.wrapper-modules.wrappers.eza.wrap {
            inherit pkgs;
            imports = [ self.wrappersModules.eza ];
        };
    };

    flake.nixosModules.eza = { pkgs, lib, ... }: {
        environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.eza ];
    };

    flake.wrappersModules.eza = { lib, ... }: {
        theme = builtins.fetchurl {
            url = "https://raw.githubusercontent.com/eza-community/eza-themes/main/themes/gruvbox-dark.yml";
            sha256 = "sha256:135zbmpx9bhy18wfh50bvnwazdkd4svd8b21hwlaz6in1i4p7z7a";
        };
    };
}
