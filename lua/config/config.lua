vim.opt.guicursor = ""

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.tabstop = 4

vim.opt.rnu = true
vim.opt.nu = true
vim.opt.errorbells = false
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.smartcase = true

vim.opt.wrap = false
vim.opt.mouse = ""

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.exrc = true


vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    pattern = '*.zon',
    command = 'setfiletype zig',
})

vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    pattern = '*.metal',
    command = 'setfiletype metal',
})

vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    pattern = '*.v',
    command = 'setfiletype coq',
})

vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufRead' }, {
    pattern = '*.m',
    command = 'setfiletype objc',
})

vim.api.nvim_create_autocmd( 'FileType', {
    pattern = {'html', 'css', 'nix', 'json', 'typescript', 'lua', 'javascript', 'go'},
    callback = function()
        vim.cmd [[
        set expandtab
        set shiftwidth=2
        set softtabstop=2
        set tabstop=2
        ]]
    end
})

-- vim.api.nvim_create_autocmd( 'FileType', {
--     pattern = '.zig',
--     command = 'setlocal formatoptions-=cro',
-- })

vim.o.background = "dark" -- or "light" for light mode
vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE"})
vim.wo.colorcolumn = '80'
vim.api.nvim_set_hl(0, "ColorColumn", {
    bg = "#1f1d2e", -- GUI background color
})
vim.g.zig_fmt_autosave = 0

vim.keymap.set('n', 'K', function()
  vim.lsp.buf.hover({
    border = 'rounded',
    max_width = 120,
  })
end, { desc = "LSP Hover Documentation" })
vim.opt.signcolumn = 'yes'

vim.keymap.set("n", "]q", ":cnext<CR>")
vim.keymap.set("n", "[q", ":cprevious<CR>")
vim.keymap.set("n", "<leader>m", ":make<CR>:copen<CR>")

vim.lsp.config('zls', {
  cmd = {'zls'},
  filetypes = {'zig'},
  root_markers = {'zls.json'},
})

vim.lsp.enable('zls')
