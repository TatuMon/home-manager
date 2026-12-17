# Nixvim manual: https://nix-community.github.io/nixvim/
{ pkgs, nixvim, ... }:
{
  imports = [
    nixvim.homeModules.nixvim
    (import ./clangd-config.nix)
  ];

  programs.nixvim = {
    enable = true;
    nixpkgs.pkgs = pkgs;

    #########################
    ### ↓ EDITOR CONFIG ↓ ###
    #########################
    defaultEditor = true;
    colorschemes = import ./colorschemes.nix;
    colorscheme = "gruvbox-material";
    autoCmd = import ./autoCmd.nix;
    clipboard.providers.xclip.enable = true;
    globals.mapleader = " ";
    opts = {
      number = true;
      relativenumber = true;
      tabstop = 4;
      softtabstop = 4;
      shiftwidth = 4;
      expandtab = true;
      smartindent = true;
      wrap = false;
      hlsearch = true;
      incsearch = true;
      termguicolors = true;
      scrolloff = 8;
      signcolumn = "yes";
      updatetime = 50;
      colorcolumn = "100";
    };
    keymaps = import ./keymaps/keymaps.nix;
    userCommands = import ./userCommands;

    ###################
    ### ↓ PLUGINS ↓ ###
    ###################
    extraPlugins = with pkgs; [
      {
        plugin = vimPlugins.outline-nvim;
        config = "lua require('outline').setup({})";
      }
      {
        plugin = vimPlugins.vim-bookmarks;
      }
    ];
    plugins = {
      ###############
      ### ↓ git ↓ ###
      ###############
      gitsigns = {
        enable = true;
        settings.current_line_blame = true;
      };
      lazygit = {
        enable = true;
      };

      ###############
      ### ↓ QoL ↓ ###
      ###############
      dashboard = import ./dashboard-nvim;
      grug-far.enable = true;
      undotree = {
        enable = true;
      };
      which-key.enable = true;
      trouble.enable = true;
      indent-blankline.enable = true;
      actions-preview.enable = true;
      web-devicons.enable = true;
      twilight.enable = true;
      barbar.enable = true;
      cmp = {
        enable = true;
        autoEnableSources = true;
        settings = {
          mapping = {
            __raw = ''
              cmp.mapping.preset.insert({
                ['<C-b>'] = cmp.mapping.scroll_docs(-4),
                ['<C-f>'] = cmp.mapping.scroll_docs(4),
                ['<C-Space>'] = cmp.mapping.complete(),
                ['<C-e>'] = cmp.mapping.abort(),
                ['<CR>'] = cmp.mapping.confirm({ select = true }),
              })
            '';
          };
          snippet = {
            expand = "function(args) require('luasnip').lsp_expand(args.body) end";
          };
          sources = [
            { name = "nvim_lsp"; }
            { name = "vsnip"; }
            { name = "luasnip"; }
            { name = "buffer"; }
            { name = "dap"; }
          ];
          window = {
            completion = {
              __raw = "cmp.config.window.bordered()";
            };
            documentation = {
              __raw = "cmp.config.window.bordered()";
            };
          };
        };
      };
      barbecue = {
        enable = true;
      };
      lualine = {
        enable = true;
      };
      markdown-preview = {
        enable = true;
      };
      telescope = {
        enable = true;
        extensions = {
          live-grep-args.enable = true;
        };
      };
      luasnip.enable = true;
      neo-tree = {
        enable = true;
        settings = {
          filesystem = {
            follow_current_file = {
              enabled = true;
              leave_dirs_open = true;
            };
          };
        };
      };
      nvim-autopairs = {
        enable = true;
        settings = {
          check_ts = true;
        };
      };

      lint.enable = true;
      treesitter = import ./treesitter.nix;
      conform-nvim = {
        enable = true;
        settings = {
          format_on_save = {
            timeout_ms = 200;
            lsp_fallback = true;
          };
        };
      };
      ts-context-commentstring.enable = true;
      ts-autotag.enable = true;
      lsp = import ./lsp.nix pkgs;

      #####################
      ### ↓ DEBUGGING ↓ ###
      #####################
      dap-go = {
        enable = true;
        autoLoad = true;
      };
      dap-python.enable = true;
      dap-virtual-text.enable = true;
      dap-ui.enable = true;
      dap = import ./dap;
      cmp-dap.enable = true;
    };
  };
}
