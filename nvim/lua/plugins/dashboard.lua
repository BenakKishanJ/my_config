return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    -- Enable the dashboard
    dashboard = {
      enabled = true,
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
      },

      -- Custom header
      preset = {
        header = [[
██████╗ ███████╗███╗   ██╗██╗  ██╗██╗
██╔══██╗██╔════╝████╗  ██║██║ ██╔╝██║
██████╔╝█████╗  ██╔██╗ ██║█████╔╝ ██║
██╔══██╗██╔══╝  ██║╚██╗██║██╔═██╗ ██║
██████╔╝███████╗██║ ╚████║██║  ██╗██║
╚═════╝ ╚══════╝╚═╝  ╚═══╝╚═╝  ╚═╝╚═╝

Never Give UP >>> ]],

        -- Keybindings section
        keys = {
          { icon = "󰮗", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = "", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = "", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = "󰦨", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          {
            icon = "",
            key = "c",
            desc = "Config",
            action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
          },
          { icon = "", key = "s", desc = "Restore Session", section = "session" },
          { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
          { icon = "", key = "q", desc = "Quit", action = ":qa" },
        },
      },

      -- Custom formatting
      formats = {
        icon = function(item, ctx)
          if item.file and item.file ~= "" then
            return M.icon(item.file, item.icon)
          end
          return { item.icon, width = 2, hl = "icon" }
        end,
        footer = { "%s", align = "center" },
        header = { "%s", align = "center" },
        file = function(item, ctx)
          local fname = vim.fn.fnamemodify(item.file, ":~")
          fname = ctx.width and #fname > ctx.width and vim.fn.pathshorten(fname) or fname
          local dir, file = fname:match("^(.*)/(.+)$")
          return dir and { { dir .. "/", hl = "dir" }, { file, hl = "file" } } or { { fname, hl = "file" } }
        end,
      },
    },

    -- Enable other Snacks features
    bigfile = { enabled = true },
    notifier = { enabled = true },
    quickfile = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
    styles = {
      notification = {
        wo = { wrap = true }, -- Wrap notifications
      },
    },
  },

  -- Additional keymaps for Snacks features
  keys = {
    {
      "<leader>un",
      function()
        Snacks.notifier.hide()
      end,
      desc = "Dismiss All Notifications",
    },
    {
      "<leader>bd",
      function()
        Snacks.bufdelete()
      end,
      desc = "Delete Buffer",
    },
    {
      "<leader>gg",
      function()
        Snacks.lazygit()
      end,
      desc = "Lazygit",
    },
    {
      "<leader>gb",
      function()
        Snacks.git.blame_line()
      end,
      desc = "Git Blame Line",
    },
    {
      "<leader>gB",
      function()
        Snacks.gitbrowse()
      end,
      desc = "Git Browse",
    },
    {
      "<leader>gf",
      function()
        Snacks.lazygit.log_file()
      end,
      desc = "Lazygit Current File History",
    },
    {
      "<leader>gl",
      function()
        Snacks.lazygit.log()
      end,
      desc = "Lazygit Log (cwd)",
    },
    {
      "<leader>cR",
      function()
        Snacks.rename()
      end,
      desc = "Rename File",
    },
    {
      "<c-/>",
      function()
        Snacks.terminal()
      end,
      desc = "Toggle Terminal",
    },
    {
      "<c-_>",
      function()
        Snacks.terminal()
      end,
      desc = "which_key_ignore",
    },
    {
      "]]",
      function()
        Snacks.words.jump(vim.v.count1)
      end,
      desc = "Next Reference",
    },
    {
      "[[",
      function()
        Snacks.words.jump(-vim.v.count1)
      end,
      desc = "Prev Reference",
    },
  },

  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      callback = function()
        -- Setup some globals for easier access
        _G.dd = function(...)
          Snacks.debug.inspect(...)
        end
        vim.print = _G.dd -- Override print to use snacks for :lua vim.print()
      end,
    })

    -- Custom highlight groups for better dashboard styling
    -- vim.api.nvim_create_autocmd("ColorScheme", {
    --   callback = function()
    --     vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = "#61AFEF", bold = true })
    --     vim.api.nvim_set_hl(0, "SnacksDashboardKey", { fg = "#E06C75", bold = true })
    --     vim.api.nvim_set_hl(0, "SnacksDashboardDesc", { fg = "#ABB2BF" })
    --     vim.api.nvim_set_hl(0, "SnacksDashboardIcon", { fg = "#98C379" })
    --     vim.api.nvim_set_hl(0, "SnacksDashboardFooter", { fg = "#C678DD", italic = true })
    --   end,
    -- })
  end,
}
