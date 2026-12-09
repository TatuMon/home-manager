{
  enable = true;
  settings = {
    highlight = {
      enable = true;
      additional_vim_regex_highlighting = false;
    };
    indent.enable = true;
    incrementalSelection = {
      enable = true;
      keymaps = {
        initSelection = "<C-space>";
        nodeIncremental = "<C-space>";
        scopeIncremental = "<C-i>";
        nodeDecremental = "<C-b>";
      };
    };
    ensureInstalled = [
      # Primary languages
      "rust"
      "go"
      "typescript"
      "javascript"
      "tsx"
      "jsx"
      "php"
      "html"
      "css"
      "scss"
      "c"

      # Templating
      "blade" # Laravel Blade templates

      # Database & Query languages
      "prisma" # PrismaORM schema
      "sql" # MySQL/PostgreSQL
      "pgsql" # PostgreSQL-specific (if available)

      # System & Config
      "nix"
      "json"
      "yaml"
      "toml"
      "git_config"
      "git_rebase"
      "gitattributes"
      "gitcommit"
      "gitignore"

      # Additional useful parsers
      "bash"
      "markdown"
      "regex"
      "comment" # Better comment highlighting
    ];
  };
}
