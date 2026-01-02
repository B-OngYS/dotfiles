require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "gopls", "pyright" }
vim.lsp.enable(servers)

local on_attach = require("nvchad.configs.lspconfig").on_attach
local capabilities = require("nvchad.configs.lspconfig").capabilities

local lspconfig = require("lspconfig")

-- Custom on_attach for gopls to enable format on save
local function go_on_attach(client, bufnr)
  -- Call the default on_attach first
  on_attach(client, bufnr)

  -- Set up format on save
  if client.server_capabilities.documentFormattingProvider then
    vim.api.nvim_create_autocmd("BufWritePre", {
      group = vim.api.nvim_create_augroup("GoFormatOnSave", { clear = true }),
      buffer = bufnr,
      callback = function()
        vim.lsp.buf.format({ bufnr = bufnr })
      end,
    })
  end
end

lspconfig.gopls.setup({
  on_attach = go_on_attach,
  capabilities = capabilities,
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gotmpl", "gowork" },
  root_dir = lspconfig.util.root_pattern("go.work", "go.mod", ".git"),
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        shadow = true,
      },
      staticcheck = true,
      gofumpt = true,
    },
  },
})

lspconfig.yamlls.setup {
  on_attach = require("nvchad.configs.lspconfig").on_attach,
  capabilities = require("nvchad.configs.lspconfig").capabilities,
  settings = {
    yaml = {
      validate = true,
      schemas = {
        -- Add relevant schemas
        ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
        ["https://json.schemastore.org/kubernetes.json"] = "/*.k8s.yaml"
      }
    }
  }
}

