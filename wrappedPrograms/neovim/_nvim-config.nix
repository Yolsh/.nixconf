{ lib, ... }: let
    inherit (lib.generators) mkLuaInline;
in {
    config.vim = {
        theme = {
            enable = true;
            name = "gruvbox";
            style = "dark";
        };

        lsp = {
            enable = true;
            mappings = {
                goToDefinition = "<leader>gd";
            };
        };

        diagnostics = {
            enable = true;
            config = {
                virtual_lines = {
                    current_line = true;
                };
            };
        };

        languages = {
            enableFormat = true;
            enableTreesitter = true;
            
            nix.enable = true;
            markdown = {
                enable = true;
                extensions.markview-nvim.enable = true;
            };
            bash.enable = true;
            python.enable = true;
            make.enable = true;
            clang.enable = true;

        };

        opts = {
            tabstop = 4;
            shiftwidth = 4;
            wrap = true;
            incsearch = true;
            scrolloff = 8;
            updatetime = 50;
        };

        autopairs.nvim-autopairs.enable = true;

        telescope = {
            enable = true;
            mappings = {
                findFiles = "<leader>ff";
                gitFiles = "<leader>fg";
                findProjects = "<leader>fp";
            };
        };

        navigation.harpoon = {
            enable = true;
            mappings = {
                listMarks = "<C-e>";
                markFile = "<leader>m";
                file1 = "<C-h>";
                file2 = "<C-j>";
                file3 = "<C-k>";
                file4 = "<C-l>";
            };
        };

        utility.undotree.enable = true;
        undoFile = {
            enable = true;
            path = mkLuaInline "os.getenv('HOME') .. '/.nvim/undo'";
        };

        git.vim-fugitive.enable = true;

        keymaps = [
            {
                key = "<leader>ft";
                mode = "n";
                action = "<cmd>Explore<CR>";
                desc = "Open Netrw";
            }

            {
                key = "<leader>u";
                mode = "n";
                action = "<cmd>UndotreeToggle<CR>";
                desc = "Open UndoTree";
            }

            {
                key = "<leader>g";
                mode = "n";
                action = "<cmd>Git<CR>";
                desc = "Open git window";
            }

            {
                key = "J";
                mode = "v";
                action = ":m '>+1<CR>gv=gv";
                desc = "move text down in visual mode (auto tab)";
            }

            {
                key = "K";
                mode = "v";
                action = ":m <-2<CR>gv=gv";
                desc = "move text up in visual mode (auto tab)";
            }

            {
                key = "<C-u>";
                mode = "n";
                action = "<C-u>zz";
                desc = "half page up keep cursor in place";
            }

            {
                key = "<C-d>";
                mode = "n";
                action = "<C-d>zz";
                desc = "half page down keep cursor in place";
            }

            {
                key = "n";
                mode = "n";
                action = "nzzzv";
                desc = "searches stay in the middle";
            }

            {
                key = "N";
                mode = "n";
                action = "Nzzzv";
                desc = "searches stay in the middle";
            }

            {
                key = "<leader>y";
                mode = "n";
                action = "\"+y";
                desc = "paste to clipboard";
            }

            {
                key = "<leader>y";
                mode = "v";
                action = "\"+y";
                desc = "paste to clipboard";
            }

            {
                key = "<leader>Y";
                mode = "n";
                action = "\"+Y";
                desc = "paste to clipboard";
            }

            {
                key = "Q";
                mode = "n";
                action = "<nop>";
                desc = "removed";
            }

            {
                key = "<leader>s";
                mode = "n";
                action = ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>";
                desc = "replace the word currently under the cursor";
            }

        ];
    };
}
