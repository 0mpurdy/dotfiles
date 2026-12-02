return {

  -- C# support
  {
    'OmniSharp/omnisharp-vim',
    enabled = false,
    -- " Use the stdio version of OmniSharp-roslyn:
    -- let g:OmniSharp_server_stdio = 1
    -- " let g:OmniSharp_server_path = '/Users/mike/Downloads/omnisharp-osx/run'
    -- nnoremap <leader>gd <Plug>(doge-generate)
    ft = "cs",
    -- https://github.com/OmniSharp/Omnisharp-vim#configuration
    keys = {
      { "od", "<Plug>(omnisharp_go_to_definition)", ft = "cs", silent = true, desc = "Go to definition" },
      { "<leader>osfu", "<Plug>(omnisharp_find_usages)", ft = "cs", silent = true, desc = "Find usages" },
      { "<leader>osfi", "<Plug>(omnisharp_find_implementations)", ft = "cs", silent = true, desc = "Find implementations" },
      { "<leader>ospd", "<Plug>(omnisharp_preview_definition)", ft = "cs", silent = true, desc = "Preview definition" },
      { "<leader>ospi", "<Plug>(omnisharp_preview_implementations)", ft = "cs", silent = true, desc = "Preview implementations" },
      { "<leader>ost", "<Plug>(omnisharp_type_lookup)", ft = "cs", silent = true, desc = "Type lookup" },
      { "<leader>osd", "<Plug>(omnisharp_documentation)", ft = "cs", silent = true, desc = "Documentation" },
      { "<leader>osfs", "<Plug>(omnisharp_find_symbol)", ft = "cs", silent = true, desc = "Find symbol" },
      { "<leader>osfx", "<Plug>(omnisharp_fix_usings)", ft = "cs", silent = true, desc = "Fix usings" },
      { "<C-\\>", "<Plug>(omnisharp_signature_help)", mode = { "n", "i" }, ft = "cs", silent = true, desc = "Signature help" },

      -- Navigate up and down by method/property/field
      -- { "[[", "<Plug>(omnisharp_navigate_up)", ft = "cs", silent = true, desc = "Navigate up" },
      -- { "]]", "<Plug>(omnisharp_navigate_down)", ft = "cs", silent = true, desc = "Navigate down" },

      -- Find all code errors/warnings for the current solution and populate the quickfix window
      { "<leader>osgcc", "<Plug>(omnisharp_global_code_check)", ft = "cs", silent = true, desc = "Global code check" },

      { "<leader>os=", "<Plug>(omnisharp_code_format)", ft = "cs", silent = true, desc = "Code format" },
    },
  },

}
