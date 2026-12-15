return {
  "goolord/alpha-nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },

  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    -- Custom Linux ASCII Art
    dashboard.section.header.val = {
      [[ __         __     __   __     __  __     __  __    ]],
      [[/\ \       /\ \   /\ "-.\ \   /\ \/\ \   /\_\_\_\   ]],
      [[\ \ \____  \ \ \  \ \ \-.  \  \ \ \_\ \  \/_/\_\/_  ]],
      [[ \ \_____\  \ \_\  \ \_\\"\_\  \ \_____\   /\_\/\_\ ]],
      [[  \/_____/   \/_/   \/_/ \/_/   \/_____/   \/_/\/_/ ]],
    }

    -- Existing ASCII Art (kept aside)
    -- local previous_header = {
    -- [[⣿ ⣿⡇⣿⡇⢸⡇⢠⣿⣯⠀⢸⡇⠘⠀⢸⣿⣿⡟⠘⠉⣡⡴⣾⣿⣶⣌⠙⣻⠗⠸⠿⡇⢸⣿⣿⣿⡇⠀⡇⠀⠀⢸⣿⣿⡃⢸⣷ ]],
    -- [[⣿⣿⣿⡇⣿⣿⣿⡇⣿⣿⣿⠀⢸⡇⣿⠀⢇⣿⣿⣿⣿⣿⣿⣿⣷⡸⣿⣿⣿⣿⣮⡻⣿⣿⣿⣎⢻⣿⡇⠀⡇⠀⠀⢸⣿⣿⣿⢸⣿]],
    -- [[⣿⣿⣿⣷⣿⣿⣿⡇⣿⣿⣿⣿⠸⢣⣿⣿⣿⡏⠁⣾⡞⡿⡇⠡⡘⣿⣿⡜⡷⢣⣿⢸⣿⣧⢻⡇⣇⣿⡇⠁⣿⢸⡇⢸⣿⣿⣿⢸⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⡇⣿⣿⡟⢱⣿⣿⢸⢸⣿⡏⡟⠘⢉⣛⡄⢃⢻⣆⢸⣷⡇⣟⢀⣙⠿⠄⣻⢠⣭⡏⣿⣷⢘⢿⡇⢸⣿⣿⣿⢸⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⡇⣿⡋⢎⣾⢟⣩⢸⡜⠏⡆⣿⢻⠿⢿⣻⡎⠀⠛⣾⢸⠇⣋⡼⢿⣿⣿⣿⢸⣿⣿⢸⣿⣇⣎⠇⢸⣿⣿⣿⣾⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⣷⣿⣿⣷⣄⠺⠋⣾⣧⢀⠀⣉⣠⣶⠒⠢⣀⣶⣦⣥⣌⣁⡗⢊⠀⠤⣉⠻⣻⣻⣏⢼⣿⠌⢫⡄⢸⣿⣿⣿⣿⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⢠⡿⢡⠘⣃⢿⣿⣷⣤⣼⣿⣿⣿⣿⣿⣿⣿⣿⣄⣠⣿⣇⡛⠿⠛⡈⠁⣿⣿⡇⢸⣿⣿⣿⣿⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠀⣼⠀⡜⠀⠹⢘⣏⣉⠙⢻⣿⣿⣿⣿⣿⣿⣿⠛⠛⠛⢿⣿⡇⠀⣼⠁⠀⣿⣿⡇⢸⣿⣿⣿⣿⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡄⣷⣌⡘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⢃⢠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⣬⣃⠰⠘⢿⣿⣿⣿⠉⠭⠭⠋⢻⣿⣿⣿⣿⠃⢀⣀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠐⠈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⡁⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⢛⣵⡇⠀⠀⠳⣮⣛⠿⢿⣿⡿⠟⡋⢅⡾⠁⢨⣍⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿]],
    -- [[⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⡛⢫⡭⠴⣣⡿⢿⠇⠀⠀⠐⠨⠉⠛⠳⠶⢞⣫⠶⠋⠀⠀⠸⣛⢷⢉⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿]],
    -- [[           ⣿⢛⣵⣿⣿⣿⣿⣿⣿⣿⣿⣮⣝⢿⣯⡳⣯⣳⣯⡻⣿⢷⣝⣶⣭⣛⣺⣿⣿⣿]],
    -- [[           ⣯⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⢿⣮⡻⡦⡻⣍⠻⣞⢷⡹⣯⠳⣯⣻⣧⣿⣿]],
    -- [[           ⣿⣿⣿⣿⣿⣿⣿⣿⣟⣿⣯⢷⢬⡻⣻⡬⣞⠾⡎⣻⣮⡫⢙⢞⢷⣵⣿⣿⣿⣿]],
    -- [[           ⣿⣿⣿⣿⡿⣟⣎⠻⣯⢞⣿⣞⡆⢿⣮⣛⢝⠋⣠⣿⣿⣿⣮⠋⢋⢵⣯⡟⣿⣿]],
    -- [[           ⣿⣿⣿⣿⣟⠽⣮⢾⢮⣫⢫⢿⡞⣖⢔⡾⠿⠏⣄⡠⢂⣫⣿⣿⣶⠙⣨⢘⣿⣿]],
    -- [[           ⣿⣿⣿⣿⣿⣧⡊⢷⡫⢻⣷⡁⣿⣿⣼⣾⣿⣿⢱⢃⣾⣿⣿⣿⣿⡆⣼⠘⣿⣿]],
    -- [[           ⣿⣿⣿⡻⡻⣯⠺⣮⡻⠑⢱⣿⣞⢯⣾⣿⣿⣿⣿⣾⣿⣿⣿⣿⣿⣿⡘⢤⣿⣿]],
    -- [[           ⠻⣿⣯⢷⡽⡝⣷⡹⣥⣤⠱⢋⢜⣻⠽⣿⣿⣿⣿⣿⣿⢟⣯⠛⢿⣿⡇⣾⣿⣿]],
    -- [[           ⡇⣝⢿⣇⢝⢟⢮⢋⢾⣿⣴⢗⢁⣴⣿⣿⣿⣿⣿⡿⣣⠟⢡⣀⢶⣿⠇⠙⢿⣿]],
    -- [[           ⣿⣸⡑⣿⡻⡳⣗⢿⡳⣝⢿⣷⣿⣿⣿⣿⣿⡟⡵⠛⢁⣴⡿⣫⢎⣿⠀⠀⠈⠻]],
    -- [[           ⣿⡇⣇⣹⡽⣞⢝⢷⢝⣯⡝⠿⣿⣿⣿⣿⣿⣇⢀⣀⣟⡫⡪⢊⣽⠇⠀⠀⠀⠀]],
    -- [[           ⣿⣿⣘⣒⣻⢹⣆⣷⣝⣯⡿⣰⣼⣽⠻⢿⣿⣿⣿⣶⣷⠾⢿⡟⣫⣾⠂⠀⠀⠀]],
    -- [[           ⣿⣿⣿⣿⣫⣦⣛⣺⣭⣷⣶⣶⣖⢶⡦⣞⡮⢭⡁⠀⠀⠀⠀⠉⠨⡀⠄⠀⠀⠀]],
    -- [[           ⣿⣿⣿⢡⢿⣿⣿⣿⣿⣿⢧⣾⣝⠷⢮⣜⣻⣿⢷⣶⣄⠀⠀⠀⠀⠀⠀⠀⠀⠀]],
    -- [[           ⣿⣿⢇⠟⢕⢦⣶⣲⢶⣿⣭⣗⡾⣧⣤⡙⢿⣿⣷⣮⣟⢷⣄⠀⠀⠀⠀⠀⠀⠀]],
    -- [[                                                 ]],
    -- [[           █▄░█ █▀▀ █▀█  █░█  █ █▀▄▀█            ]],
    -- [[           █░▀█ ██▄ █▄█ ░█▄█░ █ █░▀░█            ]],
    -- [[                                                 ]],
    -- [[              ░░░░░ MOHIITP ░░░░░                ]],
    -- }
    -- Buttons
    dashboard.section.buttons.val = {
      dashboard.button(
        "f",
        "  Find all files",
        "<cmd>lua require('telescope.builtin').find_files({ find_command = { 'rg', '--files', '--hidden', '--no-ignore', '-g', '!.git' } })<CR>"
      ),
      dashboard.button("r", "  Recent files", "<cmd>Telescope oldfiles<CR>"),
      dashboard.button("g", "  Grep text", "<cmd>Telescope live_grep<CR>"),
      dashboard.button("q", "  Quit", "<cmd>qa<CR>"),
    }

    -- Footer
    local ok_lazy, lazy = pcall(require, "lazy")
    if ok_lazy then
      local stats = lazy.stats()
      dashboard.section.footer.val = {
        "",
        string.format("⚡ Neovim loaded %d/%d plugins in %.2fms", stats.loaded, stats.count, stats.startuptime),
      }
    else
      dashboard.section.footer.val = {
        "",
        "⚡ Neovim ready",
      }
    end

    -- Styling (Gruvbox palette)
    local function set_dashboard_hl()
      -- Header letters (Gruvbox bright accents)
      vim.api.nvim_set_hl(0, "AlphaHeaderL", { fg = "#fb4934", bold = true })
      vim.api.nvim_set_hl(0, "AlphaHeaderI", { fg = "#fe8019", bold = true })
      vim.api.nvim_set_hl(0, "AlphaHeaderN", { fg = "#fabd2f", bold = true })
      vim.api.nvim_set_hl(0, "AlphaHeaderU", { fg = "#b8bb26", bold = true })
      vim.api.nvim_set_hl(0, "AlphaHeaderX", { fg = "#83a598", bold = true })

      -- Buttons, shortcuts, and footer (Gruvbox fg1 / orange / gray)
      vim.api.nvim_set_hl(0, "AlphaButtons", { fg = "#ebdbb2" })
      vim.api.nvim_set_hl(0, "AlphaShortcut", { fg = "#fe8019", bold = true })
      vim.api.nvim_set_hl(0, "AlphaFooter", { fg = "#928374", italic = true })
    end

    set_dashboard_hl()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("AlphaDashboardColors", { clear = true }),
      callback = set_dashboard_hl,
    })

    local letter_spans = {
      { "AlphaHeaderL", 0, 10 },
      { "AlphaHeaderI", 10, 17 },
      { "AlphaHeaderN", 17, 29 },
      { "AlphaHeaderU", 29, 41 },
      { "AlphaHeaderX", 41, 52 },
    }

    local header_hl = {}
    for _, line in ipairs(dashboard.section.header.val) do
      local line_hl = {}
      for _, span in ipairs(letter_spans) do
        local start_col = math.min(span[2], #line)
        local end_col = math.min(span[3], #line)
        table.insert(line_hl, { span[1], start_col, end_col })
      end
      table.insert(header_hl, line_hl)
    end

    dashboard.section.header.opts.hl = header_hl
    dashboard.section.buttons.opts.hl = "AlphaButtons"
    dashboard.section.footer.opts.hl = "AlphaFooter"

    alpha.setup(dashboard.opts)
  end,
}
