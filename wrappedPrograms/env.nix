{ self, inputs, lib, ... }: {
    perSystem = { pkgs, self', ... }: {
        packages.editor = let
            launchScript = pkgs.writeShellScript "editor" ''
                SESSION="dev"
                TMUX=${self'.packages.tmux}
                NVIM=${self'.packages.neovim}

                if [ -n "$TMUX"]; then
                    $TMUX has-session -t "$SESSION" 2>/dev/null || {
                        $TMUX new-session -d -s "$SESSION" -n nvim
                        $TMUX send-keys -t "$SESSION:nvim" "$NVIM ." Enter
                        $TMUX new-window -t "$SESSION" -n term
                    }
                    $TMUX switch-client -t "$SESSION:nvim"
                else
                    $TMUX new-session -d -s "$SESSION" -n nvim
                    $TMUX send-keys -t "$SESSION:nvim" "$NVIM ." Enter
                    $TMUX new-window -t "$SESSION" -n term
                    $TMUX select-window -t "$SESSION:nvim"
                    $TMUX attach-session -t "$SESSION"
                fi
            '';
        in inputs.wrappers.lib.wrapPackage {
            inherit pkgs;
            package = pkgs.symlinkJoin {
                name = "editor";
                paths = with self'.packages; [
                    neovim
                    tmux
                ];
            };
            exePath = launchScript;
            env.EDITOR = lib.getExe self'.packages.neovim;
        };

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
