return {
  {
    "williamboman/mason.nvim",
    lazy = false,
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    opts = {
      auto_install = true,
    },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {"clangd","pyright","ts_ls"},
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    version="*",
    lazy = false,
    config = function()
      local capabilities = require('cmp_nvim_lsp').default_capabilities()
      
      local servers = { "ts_ls", "solargraph", "html", "lua_ls", "clangd", "pyright" }

      for _, server in ipairs(servers) do
        -- Inject our autocomplete capabilities into the server config
        vim.lsp.config(server, {
          capabilities = capabilities
        })
        -- Boot the server up
        vim.lsp.enable(server)
      end

      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
    end,
  },
}
