{ self, inputs, ... }: {
    perSystem = { pkgs, ... }: {
        packages.starship = inputs.wrapper-modules.wrappers.starship.wrap {
            inherit pkgs;
            imports = [ self.wrappersModules.starship ];
        };
    };

    flake.nixosModules.starship = { pkgs, lib, ... }: {
        programs.starship = {
            enable = true;
            package = self.packages.${pkgs.stdenv.hostPlatform.system}.starship;
        };
    };

    flake.wrappersModules.starship = {
        settings = {
            "$schema" = "https://starship.rs/config-schema.json";
            add_newline = true;
            palette = "my_gruv";
            format = ''
        [](bg:bg_1 fg:bg_0)[](bg:bg_2 fg:bg_1)[](bg:bg_3 fg:bg_2)[](bg:bg_aqua fg:bg_3)$username[](bg:bg_yellow fg:bg_aqua)$git_branch$git_status[](bg:bg_orange fg:bg_yellow)$python$c$haskell[](fg:bg_orange)
        [ ](fg:bg_blue)$directory$character'';
            palettes = {
                my_gruv = {
                    fg_0 = "#fbf1c7";
                    bg_0 = "#282828";
                    bg_1 = "#3c3836";
                    bg_2 = "#504945";
                    bg_3 = "#665c54";
                    bg_blue = "#458588";
                    bg_aqua = "#689d6a";
                    bg_green = "#98971a";
                    bg_orange = "#d65d0e";
                    bg_purple = "#b16286";
                    bg_red = "#cc241d";
                    bg_yellow = "#d79921";
                };
            };
            username = {
                show_always = true;
                style_user = "bg:bg_aqua fg:bg_1";
                style_root = "bg:bg_aqua fg:bg_1";
                format = "[ $user ]($style)";
            };
            git_branch = {
                style = "bg:bg_yellow fg:bg_1";
                format = "[ $symbol$branch(:$remote_branch)]($style)";
            };
            git_status = {
                format = "[\\[$all_status$ahead_behind\\] ]($style)";
                style = "bold fg:bg_1 bg:bg_yellow";
            };
            directory = {
                format = "[$path](fg:bg_blue)[ $read_only](fg:bg_blue)";
                read_only = " ";
                home_symbol = "~  ";
            };
            character = {
                success_symbol = "[](bold fg:bg_green)";
                error_symbol = "[](bold fg:bg_red)";
            };
            c = {
                symbol = " ";
                style = "bg:bg_orange";
                format = "[[ $symbol( $version) ](fg:fg_0 bg:bg_orange)]($style)";
            };
            python = {
                symbol = " ";
                style = "bg:bg_orange";
                format = "[[ $symbol( $version) ](fg:fg_0 bg:bg_orange)]($style)";
            };
            haskell = {
                symbol = " ";
                style = "bg:bg_orange";
                format = "[[ $symbol( $version) ](fg:fg_0 bg:bg_orange)]($style)";
            };
        };
    };
}
