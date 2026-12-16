local picker_exclude = {
	-- Custom
	".codex",
	".local/opt/antigravity",
	".tmux",
	"github.com",
	-- Version control & OS
	".git",
	".svn",
	".hg",
	".DS_Store",
	"Thumbs.db",
	-- Dependencies
	"node_modules",
	"venv",
	".venv",
	"env",
	"__pycache__",
	"vendor",
	".cargo",
	"target",
	".gradle",
	".m2",
	-- Build outputs & caches
	"dist",
	"build",
	"out",
	".next",
	".nuxt",
	".svelte-kit",
	".astro",
	"coverage",
	".nyc_output",
	".cache",
	".tmp",
	"tmp",
	".pytest_cache",
	".mypy_cache",
	".ruff_cache",
	".terraform",
	-- Lockfiles, minified assets & binaries
	"*.lock",
	"package-lock.json",
	"yarn.lock",
	"pnpm-lock.yaml",
	"*.min.js",
	"*.min.css",
	"*.map",
	"*.pyc",
	"*.pyo",
	"*.exe",
	"*.dll",
	"*.so",
	"*.dylib",
	"*.o",
	"*.a",
	"*.bin",
	"*.wasm",
	-- Media & fonts
	"*.png",
	"*.jpg",
	"*.jpeg",
	"*.gif",
	"*.webp",
	"*.ico",
	"*.mp4",
	"*.mp3",
	"*.woff",
	"*.woff2",
	"*.ttf",
	"*.eot",
	"*.zip",
	"*.tar.gz",
	"*.pdf",
}

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {

		bigfile = { enabled = true },

		dashboard = { enabled = false },
		explorer = { enabled = true },
		indent = { enabled = true },
		input = { enabled = true },
		notifier = {
			enabled = true,
			timeout = 3000,
		},
		picker = {
			enabled = true,
			layout = "telescope",
			sources = {
				files = {
					hidden = true,
					ignored = false,
					exclude = picker_exclude,
				},
				grep = {
					exclude = picker_exclude,
				},
				grep_word = {
					exclude = picker_exclude,
				},
			},
		},
		quickfile = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = false },
		statuscolumn = { enabled = true },
		words = { enabled = true },
	},
	keys = {
		-- Git
		{
			"<leader>z",
			function()
				Snacks.zen()
			end,
			desc = "Toggle Zen Mode",
		},
		{
			"<leader>n",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "Notification History",
		},
	},
	init = function()
		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			callback = function()
				-- Setup some globals for debugging (lazy-loaded)
				_G.dd = function(...)
					Snacks.debug.inspect(...)
				end
				_G.bt = function()
					Snacks.debug.backtrace()
				end

				-- Override print to use snacks for `:=` command
				if vim.fn.has("nvim-0.11") == 1 then
					vim._print = function(_, ...)
						dd(...)
					end
				else
					vim.print = _G.dd
				end

				-- Essential toggle mappings
				Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
				Snacks.toggle.diagnostics():map("<leader>ud")
				Snacks.toggle.inlay_hints():map("<leader>uh")
				Snacks.toggle.indent():map("<leader>ug")
			end,
		})
	end,
}
