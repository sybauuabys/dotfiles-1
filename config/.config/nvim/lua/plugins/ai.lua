-- AI plugins
return {
  -- Codeium (free AI completion)
  {
    "Exafunction/codeium.nvim",
    event = "BufEnter",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "hrsh7th/nvim-cmp",
    },
    config = function()
      require("codeium").setup({
        enable_chat = true,
        server = {
          api = {
            host = "localhost",
            port = 11434,
          },
        },
      })
    end,
  },
  -- Ollama API integration
  {
    "nomnivore/ollama.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    cmd = "Ollama",
    keys = {
      { "<leader>oo", "<cmd>Ollama<cr>", desc = "Ollama" },
      { "<leader>oc", "<cmd>Ollama Chat<cr>", desc = "Ollama Chat" },
      { "<leader>og", "<cmd>Ollama Generate<cr>", desc = "Ollama Generate" },
    },
    config = function()
      require("ollama").setup({
        model = "llama3",
        url = "http://127.0.0.1:11434",
      })
    end,
  },
}
