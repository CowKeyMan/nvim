-- save and restore vim
return {
  "folke/persistence.nvim",
  opts =  {
      options = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "folds" },
  },
  config = function(_, opts)
    opts.dir = vim.fn.getcwd() .. "/.vim_sessions/" .. vim.uv.os_uname().sysname .. ".nvim/"

    vim.fn.mkdir(opts.dir, "p")

    require("persistence").setup(opts)

    local group = vim.api.nvim_create_augroup("PersistenceSetup", { clear = true })

    -- Automatically load the platform-specific session on startup
    vim.api.nvim_create_autocmd("VimEnter", {
      group = group,
      nested = true,
      callback = function()
        if vim.fn.argc() == 0 and not vim.g.started_with_stdin then
          require("persistence").load()
        end
      end,
    })

    -- Prevent the squished/tabbed window layout bug
    vim.api.nvim_create_autocmd("User", {
      group = group,
      pattern = "PersistenceLoadPost",
      callback = function()
        vim.cmd("wincmd =")
      end,
    })

    -- Autosave every time you save a file
    vim.api.nvim_create_autocmd("BufWritePost", {
      group = group,
      callback = function()
        if require("persistence").fire then
          require("persistence").save()
        end
      end,
    })

  -- Do not run if there are command line params (specific files to open)
  vim.api.nvim_create_autocmd("VimEnter", {
      group = group,
      callback = function()
        if vim.fn.argc() == 0 and not vim.g.started_with_stdin then
          require("persistence").load()
        else
          require("persistence").stop() 
        end
      end,
    })
  end,
}
