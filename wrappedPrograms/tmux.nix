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
        configBefore = ''
            set -g tree-mode-border-style bg=default
            set -g tree-mode-selection-style bg=default
            set -g default-terminal "xterm-ghostty"

            set -g focus-events on

            set -g default-command "${self.packages.${pkgs.stdenv.hostPlatform.system}.fish}/bin/fish"

            set -g status-position top
            set -g status-style "bg=#3c3836,fg=#a89984"
            set -g pane-border-style fg=#a89984
            set -g pane-active-border-style #ebdbb2

            set -g status-left-length 99
            set -g status-left "#[bg=#d79921,fg=#3c3836,bold] #S #[bg=#504945,fg=#d79921] #[bg=#504945,fg=#ebdbb2]#(hostname -s) #[bg=#3c3836,fg=#504945]"

            setw -g window-status-format "#[bg=#504945,fg=#3c3836] #I  #W #[bg=#3c3836,fg=#504945]"
            setw -g window-status-current-format "#[bg=#d79921,fg=#3c3836,bold] #I  #W #[bg=#3c3836,fg=#d79921]"
            set -g window-status-separator "#[fg=#{?window_active,#d79921,#504945},bg=#3c3836]#[fg=#{?next_window_active,#d79921,#504945},bg=#3c3836]"
            set -g status-right-length 99
            set -g status-right "#[fg=#504945,bg=#3c3836]#[bg=#504945,fg=#ebdbb2] NETWORK  #{battery_icon}|#{battery_percentage} #[bg=#504945,fg=#d79921]#[fg=#3c3836,bg=#d79921,bold] 󰥔 %H:%M  %d-%m-%Y "

            set -g status-format[0] "#[align=left]#{E:status-left}#[align=absolute-centre]#{W:#{?window_start_flag,#[fg=#{?window_active,#d79921,#504945}],}}#{W:#[range=window|#{window_index}]#{?window_active,#{E:window-status-current-format},#{E:window-status-format}}#{?loop_last_flag,,#{E:window-status-separator}}}#[bg=default]#[align=right]#{E:status-right}"
        '';
        plugins = [
            {
                plugin = pkgs.tmuxPlugins.resurrect;
                before = [ "continuum" ];
                configBefore = ''
                    set -g @resurrect-strategy-nvim 'session'
                    set -g @resurrect-capture-pane-contents 'off'
                '';
            }
            {
                plugin = pkgs.tmuxPlugins.continuum;
                configBefore = ''
                    set -g @continuum-restore 'on'
                    set -g @continuum-save-interval '5'
                '';
            }
            {
                plugin = pkgs.tmuxPlugins.battery;
                configBefore = ''
                    set -g @batt_icon_charge_tier8 ' '
                    set -g @batt_icon_charge_tier7 ' '
                    set -g @batt_icon_charge_tier6 ' '
                    set -g @batt_icon_charge_tier5 ' '
                    set -g @batt_icon_charge_tier4 ' '
                    set -g @batt_icon_charge_tier3 ' '
                    set -g @batt_icon_charge_tier2 ' '
                    set -g @batt_icon_charge_tier1 ' '
                    set -g @batt_icon_status_charging ' '
                '';
            }
        ];
    };
}
