{ self, inputs, ... }: {
    flake.nixosModules.desktop = { pkgs, ... }: let
        selfpkgs = self.packages."${pkgs.stdenv.hostPlatform.system}";
    in {
        imports = [
            self.nixosModules.gtk
            #zen
        ];

        programs = {
            niri = {
                enable = true;
                package = selfpkgs.niri;
                useNautilus = true;
            };
        };

        environment.systemPackages = with pkgs; [
            selfpkgs.terminal
            inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
            wl-clipboard
            whatsapp-electron
            teams-for-linux
            discord
            nautilus
        ];

        fonts = {
            packages = with pkgs; [ nerd-fonts.jetbrains-mono ];

            fontconfig.defaultFonts = {
                serif = ["JetBrainsMono Nerd Font"];
                sansSerif = ["JetBrainsMono Nerd Font"];
                monospace = ["JetBrainsMono Nerd Font"];
            };
        };

        time.timeZone = "Europe/London";
        i18n.defaultLocale = "en_GB.UTF-8";
        i18n.extraLocaleSettings = {
            LC_ADDRESS = "en_GB.UTF-8";
            LC_IDENTIFICATION = "en_GB.UTF-8";
            LC_MEASUREMENT = "en_GB.UTF-8";
            LC_MONETARY = "en_GB.UTF-8";
            LC_NAME = "en_GB.UTF-8";
            LC_NUMERIC = "en_GB.UTF-8";
            LC_PAPER = "en_GB.UTF-8";
            LC_TELEPHONE = "en_GB.UTF-8";
            LC_TIME = "en_GB.UTF-8";
        };

        services = {
            upower.enable = true;
            power-profiles-daemon.enable = true;

            udisks2.enable = true;
            gnome.sushi.enable = true;
            gvfs.enable = true;
            devmon.enable = true;

            keyd = {
                enable = true;
                keyboards.default = {
                    ids = [ "*" ];
                    settings.main.capslock = "overload(control, esc)";
                };
            };
        };

        security.polkit.enable = true;

        hardware = {
            enableAllFirmware = true;

            bluetooth.enable = true;
            bluetooth.powerOnBoot = true;

            graphics = {
                enable = true;
                enable32Bit = true;
            };
        };
    };

    # need to add perSystems so can built outside of config!!
}
