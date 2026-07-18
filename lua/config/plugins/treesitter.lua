return {
  "nvim-treesitter/nvim-treesitter",
  branch = 'master',
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require'nvim-treesitter.configs'.setup {
      ensure_installed = { "lua", "zig", "c" },
      sync_install = false,
      indent = {
        enable = true,
      },

      auto_install = true,
      vim.treesitter.language.register('cpp', { 'metal' }),

      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },
    }
  end
}
