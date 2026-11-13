{ self, inputs, ... }: {
    perSystem = { pkgs, ... }: {
        packages.tmux = inputs.wrapper-modules.wrappers.tmux.wrap {
            inherit pkgs;
            imports = [ self.wrappersModules.tmux ];
        };
    };

    flake.nixosModules.tmux = { pkgs, ... }: {
        programs.tmux = {
            enable = true;
            package = self.packages.${pkgs.stdenv.hostPlatform.system}.tmux;
        };
    };

    flake.wrappersModules.tmux = { pkgs, ... }: {
        baseIndex = 1;
        prefix = "C-s";
        shell = "${pkgs.bash}/bin/bash";
        allowPassthrough = true;
        configBefore = ''
            set -g status-position top
            set -g @tmux-gruvbox 'dark'
            
            set -g @continuum-restore 'on'
            set -g @continuum-save-interval '5'

            
            set -g @resurrect-strategy-nvim 'session'
            set -g @resurrect-capture-pane-contents 'off'
        '';
        plugins = with pkgs.tmuxPlugins; [
            gruvbox
            resurrect
            continuum
        ];
    };
}
