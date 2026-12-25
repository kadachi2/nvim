return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  -- :TSUpdate is async, so quitting early leaves old parsers with new queries.
  build = function()
    require("nvim-treesitter").update(nil, { summary = true }):wait(300000)
  end,
  config = function()
    local ts = require("nvim-treesitter")
    local languages = { "lua", "rust", "vim", "vimdoc", "markdown", "markdown_inline", "python", "query", "cmake", "cpp" }

    ts.setup({})
    ts.install(languages)

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
      callback = function(ev)
        if not pcall(vim.treesitter.start, ev.buf) then
          return
        end
        vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
