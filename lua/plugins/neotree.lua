return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- Ícones para os arquivos
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup({
        window = {
          position = "left",
          width = 30,
          mapping_options = {
            noremap = true,
            nowait = true,
          },
          mappings = {
            ["<space>"] = "none", -- Desativa o espaço interno para não conflitar com sua Leader Key
          },
        },
        filesystem = {
          filtered_items = {
            visible = true, -- Mostra arquivos ocultos (como .gitignore ou .env) com transparência
            hide_dotfiles = false,
            hide_gitignored = false, -- Mostra itens no gitignore (útil para Angular/Spring node_modules/target)
          },
          follow_current_file = {
            enabled = true, -- Foca automaticamente o arquivo que você abrir no editor
          },
        },
      })

      -- ATALHO TOGGLE (Abrir e fechar com Espaço + e)
      vim.keymap.set('n', '<leader>e', ':Neotree toggle<CR>', { desc = 'Toggle File Explorer', silent = true })
    end,
  }
}
