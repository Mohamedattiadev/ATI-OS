-- Learning setup (calisma_ort/learn). Words to remember: :Value  :Why  :Hint  :Learn (a table at the top of the file shows them)
--   learn-lens: values next to the code. Put //? at the end of a line and save; :LensTrace for the scenario.
--   neotest + vitest: ✓ / ✗ next to every test, the error message on the failing line.
local learn = vim.fn.expand("~/Attia-Pro/Projects/calisma_ort/learn")
return {
  {
    dir = learn .. "/nvim/learn-lens",
    name = "learn-lens",
    cond = vim.fn.isdirectory(learn .. "/nvim/learn-lens") == 1,
    ft = { "typescript", "javascript", "typescriptreact" },
    cmd = { "Value", "Why", "Hint", "Steps", "Tests", "Clear", "Learn", "NextTask", "Done", "LearnTable", "Lens", "LensTrace", "LensHint", "LensClear", "LensToggle" },
    opts = {},
    config = function(_, opts) require("learn_lens").setup(opts) end,
    keys = {
      { "<leader>vv", "<cmd>Lens<cr>", desc = "Lens: run file, show values" },
      { "<leader>vt", "<cmd>Steps<cr>", desc = "Lens: scenario (all values)" },
      { "<leader>vh", "<cmd>Hint<cr>", desc = "Learn: next hint (try first)" },
      { "<leader>vc", "<cmd>Clear<cr>", desc = "Lens: clear values" },
      { "<leader>vo", "<cmd>LensToggle<cr>", desc = "Lens: run on save on/off" },
      { "<leader>vk", "<cmd>LearnTable<cr>", desc = "Learn: hide / show the table at the top" },
      { "<leader>vl", "<cmd>Value<cr>", desc = "Lens: show this line's value" },
      { "<leader>vs", "<cmd>Why<cr>", desc = "Learn: why does my test fail?" },
      { "<leader>v?", "<cmd>Learn<cr>", desc = "Learn: what do you want to do? (menu)" },
    },
  },
  {
    "nvim-neotest/neotest",
    dependencies = { "marilari88/neotest-vitest" },
    opts = {
      adapters = { ["neotest-vitest"] = {} },
      status = { virtual_text = true },
      output = { open_on_run = false },
    },
  },
}
