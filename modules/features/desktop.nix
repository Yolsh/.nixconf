{ self, inputs, ... }: {
    flake.nixosModules.desktop = { pkgs, ... }: let
        selfpkgs = self.packages."${pkgs.system}";
    in {
        imports = [
            #self.nixosModules.gtk
            #self.nixosModules.pipewire
            #zen
        ];

        programs.niri.enable = true;
        programs.niri.package = selfpkgs.niri;

        environment.systemPackages = [
            selfpkgs.ghostty
            inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
            pkgs.wl-clipboard
            pkgs.whatsapp-electron
            pkgs.teams-for-linux
            pkgs.discord
        ];

        fonts.packages = with pkgs; [
            nerd-fonts.jetbrains-mono
        ];

        fonts.fontconfig.defaultFonts = {
            serif = ["JetBrainsMono Nerd Font"];
            sansSerif = ["JetBrainsMono Nerd Font"];
            monospace = ["JetBrainsMono Nerd Font"];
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
