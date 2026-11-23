-- The default `root_dir` calls `on_dir(nil)` when no config/dependency is found,
-- and Neovim still starts the server in that case. Only activate when a root exists.
local default_root_dir = vim.lsp.config.oxlint.root_dir

vim.lsp.config('oxlint', {
  root_dir = function(bufnr, on_dir)
    default_root_dir(bufnr, function(root_dir)
      if root_dir then
        on_dir(root_dir)
      end
    end)
  end,
})

vim.lsp.enable('oxlint')
