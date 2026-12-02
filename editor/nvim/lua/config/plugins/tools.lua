return {

  -- Alignment tool
  {
    'junegunn/vim-easy-align',
    init = function()
      -- Start interactive EasyAlign in visual mode (e.g. vipga)
      vim.keymap.set("x", "<leader>ga", "<Plug>(EasyAlign)")
      -- Start interactive EasyAlign for a motion/text object (e.g. gaip)
      vim.keymap.set("n", "<leader>ga", "<Plug>(EasyAlign)")
    end
  },

  -- Directory navigation
  {
    'scrooloose/nerdtree',
    init = function()
      vim.keymap.set("n", "<Leader>no", ":NERDTreeToggle<cr>", {noremap=true})
      vim.keymap.set("n", "<Leader>nf", ":NERDTreeFind<cr>", {noremap=true})
    end
  },

  -- git log viewer
  {
    'isakbm/gitgraph.nvim',
    enabled = true,
    opts = {
      symbols = {
        merge_commit = '◎', -- or '◈' / '⬡'
        commit = '●',       -- or '○' / '•'
        merge_commit_end = '◎',
        commit_end = '●',

        -- Advanced symbols (Standard Unicode Box-Drawing)
        GVER = '│',
        GHOR = '─',
        GCLD = '╮',
        GCRD = '╭',
        GCLU = '╯',
        GCRU = '╰',
        GLRU = '┴',
        GLRD = '┬',
        GLUD = '┤',
        GRUD = '├',
        GFORKU = '┼',
        GFORKD = '┼',
        GRUDCD = '├',
        GRUDCU = '├',
        GLUDCD = '┤',
        GLUDCU = '┤',
        GLRDCL = '┬',
        GLRDCR = '┬',
        GLRUCL = '┴',
        GLRUCR = '┴',
      },
      format = {
        timestamp = '%H:%M:%S %d-%m-%Y',
        fields = { 'hash', 'timestamp', 'author', 'branch_name', 'tag' },
      },
      hooks = {
        -- Check diff of a commit
        on_select_commit = function(commit)
          vim.notify('Git show ' .. commit.hash)
          vim.cmd(':Git show ' .. commit.hash)
        end,
        -- Check diff from commit a -> commit b
        on_select_range_commit = function(from, to)
          vim.notify('Git diff ' .. from.hash .. '~1..' .. to.hash)
          vim.cmd(':Git diff ' .. from.hash .. '~1..' .. to.hash)
        end,
      },
    },
    keys = {
      {
        "<leader>ogl",
        function()
          require('gitgraph').draw({}, { all = true, max_count = 5000 })
        end,
        desc = "GitGraph - Draw",
      },
    },
  },

  -- not that brilliant a UI, but in a pinch
  -- for most, fugitive is far better
  {
    "NeogitOrg/neogit",
    enabled = false,
    lazy = true,
    dependencies = {
      "nvim-telescope/telescope.nvim", -- optional
    },
    cmd = "Neogit",
    keys = {
      { "<leader>ngl", function() require("neogit").action("log", "log_all_branches", { "--graph", "--decorate" })() end, desc = "Show Neogit Log" }
    },
    opts = {
      graph_style = 'unicode'
    },
  },

  -- alternative git log viewer
  {
    "rbong/vim-flog",
    enabled = true,
    lazy = true,
    cmd = { "Flog", "Flogsplit", "Floggit" },
    dependencies = {
      "tpope/vim-fugitive",
    },
    init = function()
      -- vim.keymap.set("n", "<Leader>gl", ":Flogsplit<cr>", {noremap=true})
    end
  },

  -- markdown preview
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && yarn install",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
    end,
    ft = { "markdown" },
  },

  -- AI agent
  {
    'augmentcode/augment.vim',
    enabled = false,
    init = function()
      -- vim.g.augment_disable_tab_mapping = true
      -- vim.keymap.set("i", "<c-y>", "<cmd>call augment#Accept()<cr>", {noremap=true})
      vim.keymap.set("n", "<leader>ic", ":Augment chat ", {noremap=true})
    end,
  }
}
