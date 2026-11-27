{ self, ... }: {
    perSystem = { pkgs, ... }: {
        packages.fzf = pkgs.symlinkJoin {
            name = "fzf";
            paths = [ pkgs.fzf ];

            buildInputs = [ pkgs.makeWrapper ];

            postBuild = ''
                wrapProgram $out/bin/fzf \
                --suffix FZF_DEFAULT_OPTS " " "--color=fg:#bdae93,fg+:#ebdbb2,bg:#282828,bg+:#3c3836 --color=hl:#83a598,hl+:#fb4934,info:#afaf87,marker:#8ec07c --color=prompt:#fabd2f,spinner:#8ec07c,pointer:#8ec07c,header:#83a598 --color=border:#32302f,label:#aeaeae,query:#d9d9d9 --border=rounded --preview-window=border-rounded --prompt='> ' --marker='' --pointer='󰋇' --separator='─' --scrollbar='│'"
            '';
        };
    };

    flake.nixosModules.fzf = { pkgs, ... }: {
        environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.fzf ];
    };
}
