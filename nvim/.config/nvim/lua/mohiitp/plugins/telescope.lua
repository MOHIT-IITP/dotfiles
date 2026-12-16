-- telescope.nvim
return {
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    -- branch = "0.1.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
        config = function()
          -- require("telescope").load_extension("fzf_native")
        end,
        -- build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release",
      },
    },
    config = function()
      require("telescope").setup({
        defaults = {
          file_ignore_patterns = {
            -- Version control & OS
            "%.git/",
            "%.svn/",
            "%.hg/",
            "%.DS_Store$",
            "Thumbs%.db$",
            -- Dependencies
            "node_modules/",
            "venv/",
            "%.venv/",
            "^env/",
            "/env/",
            "__pycache__/",
            "vendor/",
            "%.cargo/",
            "target/",
            "%.gradle/",
            "%.m2/",
            -- Build outputs & caches
            "dist/",
            "build/",
            "out/",
            "%.next/",
            "%.nuxt/",
            "%.svelte%-kit/",
            "%.astro/",
            "coverage/",
            "%.nyc_output/",
            "%.cache/",
            "%.tmp/",
            "tmp/",
            "%.pytest_cache/",
            "%.mypy_cache/",
            "%.ruff_cache/",
            "%.terraform/",
            -- Lockfiles, minified assets & binaries
            "%.lock$",
            "package%-lock%.json$",
            "yarn%.lock$",
            "pnpm%-lock%.yaml$",
            "%.min%.js$",
            "%.min%.css$",
            "%.map$",
            "%.pyc$",
            "%.pyo$",
            "%.exe$",
            "%.dll$",
            "%.so$",
            "%.dylib$",
            "%.o$",
            "%.a$",
            "%.bin$",
            "%.wasm$",
            -- Media & fonts
            "%.png$",
            "%.jpg$",
            "%.jpeg$",
            "%.gif$",
            "%.webp$",
            "%.ico$",
            "%.mp4$",
            "%.mp3$",
            "%.woff$",
            "%.woff2$",
            "%.ttf$",
            "%.eot$",
            "%.zip$",
            "%.tar%.gz$",
            "%.pdf$",
          },
          preview = {
            treesitter = false,
          },
          border = {
            prompt = { 1, 1, 1, 1 },
            results = { 1, 1, 1, 1 },
            preview = { 1, 1, 1, 1 },
          },
          borderchars = {
            prompt = { " ", " ", "─", "│", "│", " ", "─", "└" },
            results = { "─", " ", " ", "│", "┌", "─", " ", "│" },
            preview = { "─", "│", "─", "│", "┬", "┐", "┘", "┴" },
          },
        },
        extensions = {
          fzf = {
            fuzzy = true,                   -- false will only do exact matching
            override_generic_sorter = true, -- override the generic sorter
            override_file_sorter = true,    -- override the file sorter
            case_mode = "smart_case",
          },
        },
        pickers = {
          colorscheme = {
            enable_preview = true,
          },
          find_files = {
            hidden = true,
            find_command = {
              "rg",
              "--files",
              "--hidden",
              "--glob",
              "!{**/.git/**,**/.cache/**,**/.codex/**,**/.local/opt/antigravity/**,**/.tmux/**,**/github.com/**,**/node_modules/**,**/.next/**,**/.svelte-kit/**,**/target/**,**/dist/**,**/build/**}",
              "--path-separator",
              "/",
            },
          },
        },
      })

      -- require("telescope").load_extension("fzf")
      require("telescope").load_extension("zoxide")
      -- telescope setup
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader>ff", ":Telescope find_files<CR>", {})
      vim.keymap.set("n", "<leader><space>", ":Telescope find_files<CR>", {})
      vim.keymap.set("n", "<leader>fb", ":Telescope file_browser<cr>", {})
      vim.keymap.set("n", "<leader>gg", builtin.live_grep, {})
      vim.keymap.set("n", "<leader>fd", builtin.diagnostics, {})
      vim.keymap.set("n", "<leader>ds", builtin.lsp_document_symbols, {})
      vim.keymap.set("n", "<leader>ws", builtin.lsp_workspace_symbols, {})
      vim.keymap.set("n", "<leader>fz", ":Telescope zoxide list<CR>", {})
      vim.keymap.set("n", "<leader>fv", builtin.help_tags, {})
      vim.keymap.set("n", "<leader>fp", builtin.builtin, {})

      vim.keymap.set(
        "n",
        "<leader>jk",
        ":Telescope find_files<CR>",
        {}
      )
    end,
  },
  {
    "jvgrootveld/telescope-zoxide",
    config = function() end,
  },
  {
    "nvim-telescope/telescope-ui-select.nvim",
    config = function()
      require("telescope").setup({
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown({
              -- even more opts
            }),
          },
        },
      })
      -- To get ui-select loaded and working with telescope, you need to call
      -- load_extension, somewhere after setup function:
      require("telescope").load_extension("ui-select")
    end,
  },
}
