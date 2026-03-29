-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- add go path to nvim
vim.env.PATH = vim.env.PATH .. ":/usr/local/go/bin"
