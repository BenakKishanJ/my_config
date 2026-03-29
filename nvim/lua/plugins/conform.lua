return {
  "stevearc/conform.nvim",
  opts = {
    -- language specific formatters
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "black" },
      javascript = { "prettier" },
      java = { "google-java-format" }, -- preferred for Java
      go = { "gofumpt" }, -- preferred for Java
      markdown = { "prettier" },
      -- ["_"] = { "astgrep" }, -- fallback if no other formatter
    },

    -- define ast-grep as a formatter
    formatters = {
      astgrep = {
        command = "ast-grep",
        args = {
          "run",
          "--config",
          vim.fn.getcwd() .. "/sgconfig.yml", -- your rules
          "--rewrite",
          "$FILENAME",
        },
        stdin = false, -- ast-grep edits files directly
      },
    },
  },
}
