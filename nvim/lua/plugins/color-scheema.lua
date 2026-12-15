return {
  -- Mantém o tokyonight instalado (fallback / caso queira voltar ao escuro),
  -- mas o tema ativo é o github_light_default: mesma paleta Primer que o
  -- tema "Merino Light" do REX usa, então o nvim casa com o terminal.
  { "folke/tokyonight.nvim", priority = 1000 },
  {
    "projekt0n/github-nvim-theme",
    priority = 1000,
    opts = {},
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "github_light_default",
    },
  },
}
