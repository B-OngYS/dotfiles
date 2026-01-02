formatters_by_ft = {
  go = { "gofumpt", "goimports-reviser", "golines" },
  -- other filetypes
}

formatters = {
  ["goimports-reviser"] = {
    prepend_args = { "-rm-unused" },
  },
  golines = {
    prepend_args = { "--max-len=80" },
  },
}

