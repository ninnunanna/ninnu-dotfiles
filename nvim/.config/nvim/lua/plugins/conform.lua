return {
  -- 通用格式化插件
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local conform = require("conform")

      conform.setup({
        formatters_by_ft = {
          lua = { "stylua" },
          python = { "black", "isort" },
          javascript = { "prettier" },
          typescript = { "prettier" },
          html = { "prettier" },
          css = { "prettier" },
          json = { "jq" },
          yaml = { "yamlfmt" },
          markdown = { "prettier" },
          c = { "clang-format" },
          cpp = { "clang-format" },
          -- 更多语言...
        },
        format_on_save = {
          timeout_ms = 500,
          lsp_fallback = true, -- 如果格式化器不可用，回退到 LSP
        },
      })

      -- 按键映射
      vim.keymap.set({ "n", "v" }, "<leader>f", function()
        conform.format({
          lsp_fallback = true,
          async = false,
          timeout_ms = 500,
        })
      end, { desc = "Format file or range" })
    end,
  },
}
