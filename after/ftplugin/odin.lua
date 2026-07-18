vim.keymap.set("n", "<leader>r", ":!odin run .<CR>", { buffer = true })
vim.keymap.set("n", "<leader>b", ":!odin build .<CR>", { buffer = true })

vim.opt.makeprg = "odin build ."
vim.opt.errorformat = [[%f(%l:%c)\ %m]]
