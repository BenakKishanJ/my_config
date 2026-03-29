return {
  -- Rose Pine
  {
    "rose-pine/neovim",
    name = "rose-pine",
    priority = 1000,
    opts = {
      variant = "auto", -- auto, main, moon, or dawn
      dark_variant = "main", -- main, moon, or dawn
      dim_inactive_windows = false,
      extend_background_behind_borders = true,
    },
    config = function(_, opts)
      require("rose-pine").setup(opts)
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme rose-pine")
    end,
  },

  -- Kanagawa
  {
    "rebelot/kanagawa.nvim",
    priority = 1000,
    opts = {
      compile = false, -- enable compiling the colorscheme
      undercurl = true,
      commentStyle = { italic = true },
      functionStyle = {},
      keywordStyle = { italic = true },
      statementStyle = { bold = true },
      typeStyle = {},
      transparent = false,
      dimInactive = false,
      terminalColors = true,
      theme = "wave", -- Load "wave" theme when 'background' option is not set
      background = {
        dark = "wave", -- try "dragon" !
        light = "lotus",
      },
    },
    config = function(_, opts)
      require("kanagawa").setup(opts)
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme kanagawa")
    end,
  },

  -- Kanagawa Paper (Light variant)
  {
    "rebelot/kanagawa.nvim",
    name = "kanagawa-paper",
    priority = 1000,
    opts = {
      compile = false,
      undercurl = true,
      commentStyle = { italic = true },
      functionStyle = {},
      keywordStyle = { italic = true },
      statementStyle = { bold = true },
      typeStyle = {},
      transparent = false,
      dimInactive = false,
      terminalColors = true,
      theme = "wave",
      background = {
        dark = "wave",
        light = "lotus",
      },
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none",
            },
          },
        },
      },
      overrides = function(colors)
        local theme = colors.theme
        return {
          NormalFloat = { bg = "none" },
          FloatBorder = { bg = "none" },
          FloatTitle = { bg = "none" },
          -- Save an hlgroup with dark background and dimmed foreground
          -- so that you can use it where your still want darker windows.
          -- E.g.: autocmd TermOpen * setlocal winhighlight=Normal:NormalDark
          NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },
          -- Popular plugins that open floats will link to NormalFloat by default;
          -- set their background accordingly if you wish to keep them dark and borderless
          LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
          MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
        }
      end,
    },
    config = function(_, opts)
      require("kanagawa").setup(opts)
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme kanagawa-wave")
    end,
  },

  -- Nightfox
  {
    "EdenEast/nightfox.nvim",
    priority = 1000,
    opts = {
      options = {
        -- Compiled file's destination location
        compile_path = vim.fn.stdpath("cache") .. "/nightfox",
        compile_file_suffix = "_compiled", -- Compiled file suffix
        transparent = false, -- Disable setting background
        terminal_colors = true, -- Set terminal colors (vim.g.terminal_color_*) used in `:terminal`
        dim_inactive = false, -- Non focused panes set to alternative background
        module_default = true, -- Default enable value for modules
        styles = { -- Style to be applied to different syntax groups
          comments = "italic",
          keywords = "bold",
          types = "italic,bold",
        },
        inverse = { -- Inverse highlight for different types
          match_paren = false,
          visual = false,
          search = false,
        },
        modules = { -- List of various plugins and additional options
          -- ...
        },
      },
      palettes = {},
      specs = {},
      groups = {},
    },
    config = function(_, opts)
      require("nightfox").setup(opts)
      -- Available themes: nightfox, dayfox, dawnfox, duskfox, nordfox, terafox, carbonfox
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme nightfox")
    end,
  },

  -- zzz.vim
  {
    "r1cardohj/zzz.vim",
    priority = 1000,
    config = function()
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme zzz")
    end,
  },

  -- Atom Dark (vim-atom-dark)
  {
    "gosukiwi/vim-atom-dark",
    priority = 1000,
    config = function()
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme atom-dark")
    end,
  },

  -- Monokai Pro
  {
    "loctvl842/monokai-pro.nvim",
    priority = 1000,
    opts = {
      transparent_background = false,
      terminal_colors = true,
      devicons = true, -- highlight the icons of `nvim-web-devicons`
      styles = {
        comment = { italic = true },
        keyword = { italic = true }, -- any other keyword
        type = { italic = true }, -- (preferred) int, long, char, etc
        storageclass = { italic = true }, -- static, register, volatile, etc
        structure = { italic = true }, -- struct, union, enum, etc
        parameter = { italic = true }, -- parameter pass in function
        annotation = { italic = true },
        tag_attribute = { italic = true }, -- attribute of tag in reactjs
      },
      filter = "spectrum", -- classic | octagon | pro | machine | ristretto | spectrum
      -- Enable this will disable filter option
      day_night = {
        enable = false,
        day_filter = "pro",
        night_filter = "spectrum",
      },
      inc_search = "background", -- underline | background
      background_clear = {
        -- "float_win",
        "toggleterm",
        "telescope",
        -- "which-key",
        "renamer",
      }, -- "float_win", "toggleterm", "telescope", "which-key", "renamer", "neo-tree"
      plugins = {
        bufferline = {
          underline_selected = false,
          underline_visible = false,
          underline_fill = false,
          bold = true,
        },
        indent_blankline = {
          context_highlight = "default", -- default | pro
          context_start_underline = false,
        },
      },
      ---@param cs Colorscheme
      override = function(cs) end,
    },
    config = function(_, opts)
      require("monokai-pro").setup(opts)
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme monokai-pro")
    end,
  },

  -- Ayu Dark
  {
    "Shatur/neovim-ayu",
    priority = 1000,
    opts = {
      mirage = false, -- Use the dark variant instead of mirage for dark backgrounds
      terminal = true,
      overrides = {},
    },
    config = function(_, opts)
      require("ayu").setup(opts)
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme ayu-dark")
    end,
  },

  -- Atom One Dark (using onedark.nvim based on Atom's theme)
  {
    "navarasu/onedark.nvim",
    priority = 1000,
    opts = {
      style = "dark", -- dark, darker, cool, deep, warm, warmer, light
      transparent = false,
      term_colors = true,
      toggle_style_key = nil, -- keybind to toggle between styles
      toggle_style_list = { "dark", "darker", "cool", "deep", "warm", "warmer", "light" }, -- styles to toggle between
      code_style = {
        comments = "italic",
        keywords = "none",
        functions = "none",
        strings = "none",
        variables = "none",
      },
      lualine = {
        transparent = false, -- lualine center bar transparency
      },
      highlights = {}, -- overrides for highlights
    },
    config = function(_, opts)
      require("onedark").setup(opts)
      -- To set as default, uncomment the following line:
      -- require("onedark").load()
    end,
  },

  -- Gruvbox
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    opts = {
      undercurl = true,
      underline = true,
      bold = true,
      italic = {
        strings = true,
        comments = true,
        operators = false,
        folds = true,
      },
      strikethrough = true,
      invert_selection = false,
      invert_signs = false,
      invert_tabline = false,
      invert_intend_guides = false,
      inverse = true, -- invert background for search, diffs, statuslines, etc.
      contrast = "hard", -- can be "hard", "soft" or empty string
      palette_overrides = {},
      overrides = {},
      dim_inactive = false,
      transparent_mode = false,
    },
    config = function(_, opts)
      require("gruvbox").setup(opts)
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme gruvbox")
    end,
  },

  -- Nord
  {
    "shaunsingh/nord.nvim",
    priority = 1000,
    config = function()
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme nord")
    end,
  },

  -- Moonlight
  {
    "shaunsingh/moonlight.nvim",
    priority = 1000,
    config = function()
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme nord")
    end,
  },

  -- Dracula
  {
    "Mofiqul/dracula.nvim",
    priority = 1000,
    opts = {
      transparent_bg = false,
      lualine_bg_color = "NONE",
      italics = true,
      overrides = {},
    },
    config = function(_, opts)
      local dracula = require("dracula")
      dracula.setup(opts)
      -- To set as default, uncomment the following line:
      -- dracula.load()
    end,
  },

  {
    "pustota-theme/pustota.nvim",
    version = "*",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
  },

  {
    "projekt0n/github-nvim-theme",
    priority = 1000,
    config = function(_, opts)
      require("github-theme").setup(opts)
      -- To set as default, uncomment the following line:
      -- vim.cmd("colorscheme github_dark")
    end,
  },
}
