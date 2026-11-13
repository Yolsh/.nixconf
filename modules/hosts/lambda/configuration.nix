{self, inputs, ... }: {
    flake.nixosConfigurations.lambda = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { 
            inherit inputs self;
        };

        modules = [
            {
                nixpkgs.overlays = [
                    self.overlays.default
                ];
            }
            self.nixosModules.hostLambda
        ];
    };

    flake.nixosModules.hostLambda = { config, pkgs, ... }: {
        imports = [
            self.nixosModules.desktop
            self.nixosModules.shell
            self.nixosModules.dev
            self.nixosModules.neovim
            self.nixosModules.yolsh
            self.nixosModules.tmux

            # disk partitions and preservation
            inputs.disko.nixosModules.disko
            self.diskoConfigurations.Lambda
            inputs.impermanence.nixosModules.impermanence
            self.impermanenceConfigurations.Lambda
        ];

        # Use the systemd-boot EFI boot loader.
        boot.loader.systemd-boot.enable = true;
        boot.loader.efi.canTouchEfiVariables = true;

        hardware.facetimehd.enable = true;

        networking.hostName = "nixos";
        # networking.wireless.enable = true;
        networking.networkmanager.enable = true;

        services.displayManager.gdm.enable = true;
        services.desktopManager.gnome.enable = true;

        services.xserver.xkb = {
            layout = "us";
            variant = "mac";
        };
        console.keyMap = "uk";
        services.printing.enable = true;

        services.pulseaudio.enable = false;
        security.rtkit.enable = true;
        services.pipewire = {
            enable = true;
            alsa.enable = true;
            alsa.support32Bit = true;
            pulse.enable = true;
            # If you want to use JACK applications, uncomment this
            # jack.enable = true;
        };

        # Enable touchpad support (enabled default in most desktopManager).
        # services.libinput.enable = true;

        programs = {
            vscode = {
                enable = true;
                extensions = with pkgs.vscode-extensions; [
                    bbenoist.nix
                    ms-python.python
		    ms-toolsai.jupyter
                ];
            };
        };

        nixpkgs.config.allowUnfree = true;

        environment.systemPackages = with pkgs; [
            wget
            pdftui

            (python3.withPackages(pypkgs: with pypkgs; [
                beautifulsoup4
                cryptography
                pillow
                pycryptodome
        		requests
		        jupyterlab
		        notebook
		        matplotlib
		        ipykernel
		        pip
	        	numpy
		        pandas
    		    scikit-learn
            ]))
        ];
        
        nix.settings.experimental-features = [ "nix-command" "flakes" ];

        system.stateVersion = "26.05"; # DO NOT CHANGE!!!

    };
}
