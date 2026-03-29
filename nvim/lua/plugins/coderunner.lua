-- File: ~/.config/nvim/lua/plugins/coderunner.lua
return {
  "CRAG666/code_runner.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("code_runner").setup({
      mode = "float", -- options: "term", "toggleterm", "float"
      float = {
        border = "rounded",
      },
      filetype = {
        python = "python3 -u",
        javascript = "node",
        typescript = "ts-node",
        java = 'cd "$dir" && javac "$fileName" && java "$fileNameWithoutExt"',
        c = "cd $dir && gcc $fileName -o $fileNameWithoutExt && $dir/$fileNameWithoutExt",
        cpp = 'cd "$dir" && g++ "$fileName" -o "$fileNameWithoutExt" && "$dir/$fileNameWithoutExt"',
        go = "go run",
        rust = "cd $dir && cargo run",
        sh = "bash",
        lua = "lua",
        php = "php",
        ruby = "ruby",
        perl = "perl",
      },
    })

    -- Keymaps
    vim.keymap.set("n", "<leader>r", ":RunFile<CR>", { desc = "Run current file" })
    vim.keymap.set("n", "<leader>rc", ":RunClose<CR>", { desc = "Close runner" })
    vim.keymap.set("n", "<leader>rf", ":RunFile<CR>", { desc = "Run file" })
    vim.keymap.set("n", "<leader>rp", ":RunProject<CR>", { desc = "Run project" })
    vim.keymap.set("n", "<leader>rr", ":RunCode<CR>", { desc = "Run code" })
  end,
}
