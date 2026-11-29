local cmp = require("cmp")

-- 1. Récupérer les capacités améliorées de nvim-cmp
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- 2. Configurer les capacités par défaut pour tous les serveurs LSP
vim.lsp.config("*", {
  capabilities = capabilities,
  init_options = {
     fallbackFlags = { '--std=c++23' }
  },
})

-- Empêcher clangd d'insérer les noms des paramètres dans les parenthèses
vim.lsp.config("clangd", {
  cmd = { "clangd", "--function-arg-placeholders=0", "--fallback-style=llvm" },
})

-- 3. Activer les serveurs souhaités
vim.lsp.enable({
  "pylsp",
  "clangd",
  "bashls",
  -- Exemples pour plus tard (décommenter au besoin) :
  -- "pyright",
  -- "rust_analyzer",
  -- "ts_ls",
  -- "lua_ls",
})

-- 4. Configuration de la complétion
cmp.setup({
  mapping = cmp.mapping.preset.insert({
    ['<Tab>'] = cmp.mapping.select_next_item(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
  }),
  sources = {
    { name = 'nvim_lsp' },
  }
})
