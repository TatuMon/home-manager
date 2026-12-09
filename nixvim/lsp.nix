pkgs: {
  enable = true;
  servers = {
    nil_ls.enable = true; # Nix
    intelephense = {
      # PHP
      enable = true;
      package = pkgs.intelephense;
    };
    gopls.enable = true; # Go
    # golangci-lint-ls.enable = true; # Golanci-lint
    rust_analyzer = {
      # Rust
      enable = true;
      installCargo = false;
      installRustc = false;
    };
    pylsp.enable = true; # Python
    omnisharp.enable = true; # .NET
    nginx_language_server.enable = true; # Nginx
    lua_ls.enable = true; # Lua
    sqls.enable = true; # SQL
    ts_ls.enable = true; # TS/JS (aka tsserver)
    eslint.enable = true; # TS/JS
    jsonls.enable = true; # JSON
    tailwindcss.enable = true; # Tailwindcss
    yamlls.enable = true; # YAML
    bashls.enable = true; # Bash
    clangd = {
      enable = true;
      extraOptions = {
        std = "c99";
        x = "c-header";
      };
    };
    cmake.enable = true; # CMake
    dockerls.enable = true; # Dockerfile
    elixirls.enable = true; # Elixir
    terraformls.enable = true; # Terraform
    lemminx.enable = true; # XML
    prismals = {
      # Prisma ORM
      enable = true;
      package = pkgs.vscode-extensions.prisma.prisma;
    };
    tombi.enable = true; # TOML
  };
  postConfig = ''
    local _border = "rounded"

    vim.o.winborder = _border

    vim.diagnostic.config{
      float={border=_border},
      virtual_text = true,
    };

    require('lspconfig.ui.windows').default_options = {
      border = _border
    }
  '';
}
