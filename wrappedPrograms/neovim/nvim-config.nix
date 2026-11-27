{
    flake.nvim-conf = { pkgs, lib, ... }: let
        inherit (lib.generators) mkLuaInline;
        inherit (lib.nvim.dag) entryAfter;
        
        texlive = pkgs.texlive.override {
            python3 = pkgs.python313;
        };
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
                    goToDefinition = "<leader>ld";
                    codeAction = "<leader>la";
                };
            };

            extraPackages = [
                (texlive.combine {
                    inherit (texlive) scheme-full;
                    inherit (texlive) minted;
                })
                pkgs.imagemagick
                pkgs.ghostscript
                pkgs.poppler-utils
            ];

            diagnostics = {
                enable = true;
                config = {
                    signs.text = mkLuaInline ''
                    {
                        [vim.diagnostic.severity.ERROR] = "󰅚",
                        [vim.diagnostic.severity.WARN] = "󰀪",
                        [vim.diagnostic.severity.INFO] = "»",
                        [vim.diagnostic.severity.HINT] = "⚑",
                    }
                    '';
                };
            };

            autocmds = [
                {
                    event = [ "CursorHold" ];
                    callback = mkLuaInline ''
                        function()
                            vim.diagnostic.open_float(nil, {
                                focus = false,
                                scope = "cursor",
                                border = "rounded",
                                source = "if_many",
                            })
                        end
                    '';
                }
                {
                    event = [ "LspAttach" ];
                    callback = mkLuaInline ''
                        function(event)
                            local bufnr = event.buf
                            local client = vim.lsp.get_client_by_id(event.data.client_id)
                            if client.server_capabilities.documentSymbolProvider then
                                require("nvim-navic").attach(client, bufnr)
                            end
                        end
                    '';
                }
            ];

            startPlugins = with pkgs.vimPlugins; [
                vimtex
                vim-tpipeline
                nvim-navic
            ];

            pluginRC.breadcrumbs-navic = entryAfter [ "lspconfig" ] ''
                local navic = require("nvim-navic")
                require("nvim-navic").setup({
                    highlight = true,
                    depth_limit = 5,
                    click = true,
                    separator = " ",
                })
            '';

            globals = {
                vimtex_view_enabled = 0;
                vimtex_compiler_method = "latexmk";
                vimtex_compiler_latexmk = {
                    build_dir = "";
                    callback = 1;
                    continuous = 1;
                    executable = "latexmk";
                    options = [
                        "-pdf"
                        "-shell-escape"
                        "-interaction=nonstopmode"
                        "-synctex=1"
                    ];
                };
                tpipeline_restore = 1;
                tpipeline_fillcentre = 1;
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
                json.enable = true;
                haskell.enable = true;
                tex.enable = true;
            };

            autocomplete.blink-cmp = {
                enable = true;
                mappings = {
                    close = "<C-d>";
                    complete = "<C-space>";
                    confirm = "<CR>";
                    next = "<Tab>";
                    previous = "<S-Tab>";
                };
            };

            comments.comment-nvim.enable = true;
            statusline.lualine = {
                enable = true;
                setupOpts = {
                    options = {
                        icons_enabled = true;
                        theme = "gruvbox";
                        globalstatus = true;
                        section_separators = {
                            left = "";
                            right = "";
                        };
                        component_separators = {
                            left = "";
                            right = "";
                        };
                    };

                    sections = {
                        lualine_a = [ "mode" "location" ];
                        lualine_b = [ "lsp_status" "diagnostics" ];
                        lualine_c = [ "searchcount" ];
                        lualine_x = [ ];
                        lualine_y = [ "filetype" "filename" ];
                        lualine_z = [ 
                            "branch"
                            {
                                "@1" = "diff";
                                diff_color = {
                                    added = { fg = "#282828"; };
                                    modified = { fg = "#282828"; };
                                    removed = { fg = "#282828"; };
                                };
                            }
                        ];
                    };

                    winbar = {
                        lualine_b = [
                            {
                                "@1" = "navic";
                                draw_empty = false;
                                color_correction = "dynamic";
                            }
                        ];
                    };
                };
            };

            opts = {
                tabstop = 4;
                shiftwidth = 4;
                wrap = true;
                incsearch = true;
                scrolloff = 8;
                updatetime = 50;
            };

            clipboard = {
                enable = true;
                providers.wl-copy.enable = true;
                registers = "unnamedplus";
            };

            autopairs.nvim-autopairs.enable = true;

            telescope = {
                enable = true;
                mappings = {
                    findFiles = "<leader>ff";
                    liveGrep = "<leader>fg";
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

            utility = {
                undotree.enable = true;
                snacks-nvim = {
                    enable = true;
                    setupOpts.image.enabled = true;
                };
            };

            undoFile = {
                enable = true;
                path = mkLuaInline "os.getenv('HOME') .. '/.nvim/undo'";
            };

            git.vim-fugitive.enable = true;
            ui = {
                colorizer = {
                    enable = true;
                    setupOpts.user_default_options.names = false;
                };
            };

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
                    action = ":m '<-2<CR>gv=gv";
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
    };
}
