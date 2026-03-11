return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/nvim-cmp",
      "hrsh7th/cmp-nvim-lsp",
      "L3MON4D3/LuaSnip",
    },
    config = function()
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { 
            "lua_ls", "html", "ts_ls", "clangd", "pyright" 
        },
        automatic_installation = true,
      })

      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = vim.tbl_deep_extend(
        'force', 
        capabilities, 
        require('cmp_nvim_lsp').default_capabilities()
      )

      local servers = { "lua_ls", "html", "ts_ls", "clangd", "pyright" }
      for _, server in ipairs(servers) do
        local config = {
          capabilities = capabilities,
        }

        if server == "lua_ls" then
          config.settings = {
            Lua = {
              diagnostics = {
                globals = { "vim" }, -- <--- ทำให้มันรู้จักตัวแปร vim
              },
              workspace = {
                checkThirdParty = false, -- ปิดการถามเรื่องสภาพแวดล้อมอื่นๆ
                library = vim.api.nvim_get_runtime_file("", true), -- ให้มันรู้จัก API ของ Neovim ทั้งหมด
              },
              telemetry = { enable = false },
            },
          }
        end
        
        vim.lsp.config(server, config)
        vim.lsp.enable(server)
      end

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
          vim.keymap.set("n", "gr", require('telescope.builtin').lsp_references, opts)
        end,
      })

      local cmp = require("cmp")
      cmp.setup({
        snippet = { expand = function(args) require("luasnip").lsp_expand(args.body) end },
        mapping = cmp.mapping.preset.insert({
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping.select_next_item(),
        }),
        sources = cmp.config.sources({ { name = "nvim_lsp" } }, { { name = "buffer" } })
      })
    end,
  },
}
