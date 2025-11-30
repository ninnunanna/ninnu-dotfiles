return {
  "lukas-reineke/indent-blankline.nvim",
  event = "VeryLazy",
  main = "ibl",
  opts = {
    indent = {
      -- 例如，可以将缩进线字符设置为 '│' 以获得更细的线
      char = "│",
    },
    scope = {
      -- 启用范围高亮，通常会以另一种颜色高亮当前所在的作用域（代码块）
      enabled = true,
      -- 你可以自定义范围高亮的字符，例如 show_start 和 show_end
      -- char = "┃",
    },
  },
}
