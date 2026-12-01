-- Point every markdownlint-cli2 invocation at a single global rule file.
--
-- Needed because nvim-lint pipes the buffer in over stdin, and for stdin input
-- markdownlint-cli2 only looks for a config file in the cwd -- it does not walk
-- up parent directories. So a config at a project/vault root is ignored unless
-- nvim's cwd happens to be exactly that directory.
local config = vim.fn.stdpath("config") .. "/markdownlint.jsonc"

return {
  -- diagnostics while typing / on save (buffer sent over stdin)
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          prepend_args = { "--config", config },
        },
      },
    },
  },

  -- autofix on save (LazyVim runs markdownlint-cli2 --fix when it sees
  -- markdownlint diagnostics in the buffer)
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters = {
        ["markdownlint-cli2"] = {
          prepend_args = { "--config", config },
        },
      },
    },
  },
}
