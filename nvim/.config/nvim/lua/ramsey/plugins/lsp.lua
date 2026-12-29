return {
  'saghen/blink.cmp',
  dependencies = {
    'saghen/blink.lib',
  },
  build = function()
    require('blink.cmp').build():pwait()
  end,
  event = {
    "BufReadPre",
    "BufNewFile"
  },
  opts = {
    keymap = {
      preset = 'enter'
    },
    completion = {
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 500,
      },
      list = {
        selection = {
          preselect = true,
        },
      },
      ghost_text = {
        enabled = true,
      },
    },
    cmdline = {
      keymap = {
        preset = 'inherit'
      },
      completion = {
        menu = {
          auto_show = true,
        },
      },
    },
    signature = {
      enabled = true
    },
    sources = {
      default = {
        'lsp',
        'path',
        'snippets',
        'buffer'
      }
    },
    fuzzy = {
        implementation = "rust"
    },
  },
  config = function(_, opts)
    require("blink.cmp").setup(opts)

    vim.lsp.config("*", {
      capabilities = require("blink.cmp").get_lsp_capabilities(),
    })

    local servers = {}
    local directory = vim.fn.stdpath("config") .. "/lua/ramsey/lsp"

    for name, kind in vim.fs.dir(directory) do
      if kind == "file" and name:match("%.lua$") then
        local server = name:gsub("%.lua$", "")

        vim.lsp.config(server, require("ramsey.lsp." .. server))
        servers[#servers + 1] = server
      end
    end

    vim.lsp.enable(servers)
  end,
}
