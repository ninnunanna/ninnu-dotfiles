return {
  {
    event = "VeryLazy",
    "mason-org/mason.nvim",
    opts = {},
    config = function()
    end
  },



  {
    event = "VeryLazy",
    "neovim/nvim-lspconfig",
  },



  {
    event = "VeryLazy",
    "mason-org/mason-lspconfig.nvim",
    opts = {},
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
    config = function()

        -- 初始化Mason
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = { "lua_ls", "pyright", "clangd" }, -- 按需添加需要的LSP服务器
      automatic_installation = true, -- 自动安装缺失的LSP
    })
  
    -- 配置LSP服务器
    local lspconfig = require("lspconfig")
    local on_attach = function(client, bufnr)
      -- 在这里添加按键映射或自定义配置
    end
  
    -- 通用LSP设置
    local capabilities = require("cmp_nvim_lsp").default_capabilities()
  
    -- 配置特定语言服务器
    lspconfig.lua_ls.setup({
      on_attach = on_attach,
      capabilities = capabilities,
      settings = {
        Lua = {
          diagnostics = { globals = { "vim" } },
        },
      },
    })

    lspconfig.pyright.setup({
      on_attach = on_attach,
      capabilities = capabilities,
    })

    -- 添加其他语言服务器...

    end
  },



  --自动补全引擎
  {
    event = "VeryLazy",
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp", -- LSP作为补全源
      "hrsh7th/cmp-buffer",   -- 缓冲区补全
      "hrsh7th/cmp-path",     -- 路径补全
    },
    config = function()
      -- 配置nvim-cmp
          local cmp = require("cmp")
    cmp.setup({
      sources = {
        { name = "nvim_lsp" },
        { name = "buffer" },
        { name = "path" },
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
      }),
    })
    end,
  }
}
