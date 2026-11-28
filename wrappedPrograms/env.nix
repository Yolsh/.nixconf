{ self, inputs, lib, ... }: {
    perSystem = { pkgs, self', ... }: {
        packages.editor = let
            launchScript = pkgs.writeShellScript "editor" ''
                SESSION="dev"

                if [ -n "$TMUX"]; then
                    tmux has-session -t "$SESSION" 2>/dev/null || {
                        tmux new-session -d -s "$SESSION" -n nvim
                        tmux send-keys -t "$SESSION:nvim" "nvim" Enter
                        tmux new-window -t "$SESSION" -n term
                    }
                    tmux switch-client -t "$SESSION:nvim"
                else
                    tmux new-session -d -s "$SESSION" -n nvim
                    tmux send-keys -t "$SESSION:nvim" "nvim" Enter
                    tmux new-window -t "$SESSION" -n term
                    tmux select-window -t "$SESSION:nvim"
                    tmux attach-session -t "$SESSION"
                fi
            '';
        in (inputs.wrappers.lib.wrapModule ({
            inherit pkgs;
            package = pkgs.symlinkJoin {
                name = "editor";
                paths = with self'.packages; [
                    neovim
                    tmux
                ];
            };
            exePath = "${launchScript}";
        })).wrapper;

        packages.terminal = (inputs.wrappers.wrapperModules.ghostty.apply {
            inherit pkgs;
            imports = [ self.wrappersModules.ghostty ];
            shell = lib.getExe self'.packages.shell;
        }).wrapper;

        packages.shell = inputs.wrappers.lib.wrapPackage {
            inherit pkgs;
            package = self'.packages.fish;
            runtimeInputs = [
                self'.packages.editor
                self'.packages.bat
                self'.packages.eza
                self'.packages.fzf
                self'.packages.starship
                pkgs.unzip
                pkgs.ripgrep
                pkgs.zoxide
            ];
        };
    };
}
