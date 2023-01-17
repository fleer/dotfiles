---- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ --
---- ━━━━━━━━━━━━━━━━━❰ testing ❱━━━━━━━━━━━━━━━━━━━━━━ --
return {
	{
		"nvim-neotest/neotest",
		opt = true,
		dependencies = {
			"vim-test/vim-test",
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
			"antoinemadec/FixCursorHold.nvim",
			"nvim-neotest/neotest-python",
			"nvim-neotest/neotest-plenary",
			"nvim-neotest/neotest-go",
			"haydenmeade/neotest-jest",
			"nvim-neotest/neotest-vim-test",
			"rouge8/neotest-rust",
		},
		module = { "neotest", "neotest.async" },
		cmd = {
			"TestNearest",
			"TestFile",
			"TestSuite",
			"TestLast",
			"TestVisit",
		},
		config = function()
			require("neotest").setup({
				adapters = {
					require("neotest-python")({
						dap = { justMyCode = false },
						runnter = "pytest",
					}),
					require("neotest-jest"),
					require("neotest-go"),
					require("neotest-plenary"),
					require("neotest-vim-test")({
						ignore_file_types = { "python", "vim", "lua" },
					}),
					require("neotest-rust"),
				},
				icons = { passed = "✔", failed = "❌", skipped = "⚡", running = "⏳", unknown = "❔" },
				-- overseer.nvim
				consumers = {
					overseer = require("neotest.consumers.overseer"),
				},
				overseer = {
					enabled = true,
					force_default = true,
				},
			})

			-- vim-test
			config_test()
		end,
	},
}
