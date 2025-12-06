-- Enable relative and absolute line numbers
vim.wo.number = true       -- Show absolute line number
vim.wo.relativenumber = true -- Show relative line numbers


vim.o.textwidth = 80
vim.o.wrap = true
vim.o.linebreak = false
vim.o.colorcolumn = "80"



-- Packer plugin manager initialization
require('packer').startup(function()
  use 'wbthomason/packer.nvim'  -- Packer can manage itself

  -- LaTeX plugin with built-in compilation support
  use {
    'lervag/vimtex',
    config = function()
vim.g.vimtex_compiler_latexmk = { continuous = 0,}
      vim.g.vimtex_view_method = 'skim' 
      vim.g.vimtex_view_skim_sync = 1
      vim.g.vimtex_view_skim_activate = 1
      vim.g.vimtex_compiler_method = 'latexmk'  -- Use latexmk for compilation
      vim.g.vimtex_quickfix_mode = 0  -- Disable quickfix mode by default
    end
  }

  -- Autocompletion framework
  use 'hrsh7th/nvim-cmp'  -- Completion engine
  use 'hrsh7th/cmp-nvim-lsp'  -- LSP source for nvim-cmp
  use 'hrsh7th/cmp-buffer'  -- Buffer source for nvim-cmp
  use 'hrsh7th/cmp-path'  -- Path source for nvim-cmp
  use 'hrsh7th/cmp-vsnip'  -- Snippet source for nvim-cmp
  use 'hrsh7th/vim-vsnip'  -- Snippet engine
  
  -- LSP configuration
  use 'neovim/nvim-lspconfig'
  require'lspconfig'.texlab.setup{}
  
  -- Fuzzy finder for files, buffers, etc.
  use {
    'nvim-telescope/telescope.nvim',
    requires = { {'nvim-lua/plenary.nvim'} }
  }
  use 'navarasu/onedark.nvim'
--use 'ii14/onedark.nvim'
 -- use 'morhetz/gruvbox'
 -- use 'cocopon/iceberg.vim'
  use 'hrsh7th/vim-vsnip'       -- Snippet plugin
  use 'hrsh7th/vim-vsnip-integ'
end)


vim.cmd[[colorscheme onedark]]

require('onedark').setup {
  style = 'darker',  -- or 'cool' | 'warm' | 'deep' | 'darker'
}
require('onedark').load()

-- Lua-based configuration
vim.g.vimtex_view_general_viewer = 'open -a Skim'
vim.g.vimtex_view_general_options = '--reuse-window @pdf'


-- Ensure you have 'nvim-lspconfig' installed and configured
require'lspconfig'.texlab.setup{
    cmd = { "texlab" },  -- Ensure this matches the command to start `texlab`
    filetypes = { "tex", "bib" },
    root_dir = require'lspconfig'.util.root_pattern("*.tex"),
}

--vim.cmd[[colorscheme gruvbox]]

--vim.cmd [[
  --augroup MyLaTeXHighlighting
    --autocmd!
    --autocmd FileType tex highlight Keyword guifg=#ff0000 ctermfg=Red
  --augroup END
--]]

vim.keymap.set('n', '\\ff', ':Telescope find_files<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '\\fg', ':Telescope live_grep<CR>', { noremap = true, silent = true })


-- Enable relative and absolute line numbers
vim.wo.number = true       -- Show absolute line number
vim.wo.relativenumber = true -- Show relative line numbers


vim.api.nvim_set_keymap(
    'v', 
    '\\c', 
    [[:'<,'>s/^/%<CR>]], 
    { noremap = true, silent = true }
)

vim.api.nvim_set_keymap(
    'v', 
    '\\u', 
    [[:'<,'>s/^%/<CR>]], 
    { noremap = true, silent = true }
)


