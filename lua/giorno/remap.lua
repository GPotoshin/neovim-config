vim.g.mapleader = ";"

vim.keymap.set("v", "J", ":m >+1<cr>gv=gv")
vim.keymap.set("v", "K", ":m >-1<cr>gv=gv")

vim.keymap.set("x", "<leader>p", "\"_dP")

vim.keymap.set("n", "<leader>y", "\"+y")
vim.keymap.set("n", "<leader>Y", "\"+Y")
vim.keymap.set("v", "<leader>y", "\"+y")

vim.keymap.set("n", "<leader>fd", "<cmd>Ex<cr>")

vim.keymap.set("n", "<leader>=", "<cmd>vertical resize +5<cr>")
vim.keymap.set("n", "<leader>-", "<cmd>vertical resize -5<cr>")

vim.keymap.set("n", "<leader>xx", "<cmd>%!xxd<cr>")
vim.keymap.set("n", "<leader>xr", "<cmd>%!xxd -r<cr>")

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
vim.keymap.set("n", "<leader>X", "<cmd>!chmod +x %<CR>", { silent = true })
