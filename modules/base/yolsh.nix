{inputs, ... }: {
    flake.nixosModules.yolsh = { pkgs, config, ... }: {
        imports = [
            inputs.hjem.nixosModules.default
        ];

        users.users."yolsh" = {
            isNormalUser = true;
            description = "Josh";
            hashedPasswordFile = "/persistent/passwd";
            extraGroups = [ "networkmanager" "wheel" "video" ];
        };

        hjem = {
            extraModules = [
                inputs.hjem-rum.hjemModules.default
            ];

            users.yolsh = {
                directory = "/home/yolsh";
                user = "yolsh";
                files.".bashrc".text = ''
                    source ${config.hjem.users.yolsh.environment.loadEnv}
                    exec fish
                '';
                environment.sessionVariables = {
                    FZF_DEFAULT_COMMAND = "rg --files";
                    FZF_DEFAULT_OPS = "-m";
                };
                rum = {
                    programs = {
                        git = {
                            enable = true;
                            settings = {
                                user = {
                                    email = "joshapplebysmith@gmail.com";
                                    name = "yolsh";
                                };
                                credential.helper = [
                                    "!gh auth git-credential"
                                ];
                            };
                        };
                    };
                };
            };
            clobberByDefault = true;
        };
    };
}
