return {
    cmd = "Telescope" ,
 		keys = {
		  	{ "<leader>ff", ":Telescope find_files<CR>", desc = "find files" },
			  { "<leader>fg", ":Telescope live_grep<CR>", desc = "grep file" },
			  { "<leader>fr", ":Telescope resume<CR>", desc = "resume" },
			  { "<leader>fo", ":Telescope oldfiles<CR>", desc = "oldfiles" },
		  },
   'nvim-telescope/telescope.nvim', tag = '0.1.8',
      dependencies = { 'nvim-lua/plenary.nvim' }

    }
