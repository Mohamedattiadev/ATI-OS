return {
  {
    "supermaven-inc/supermaven-nvim",
    -- Off in the learning session (calisma_ort/learn/start.sh sets LEARN=1): no AI completion while learning.
    cond = vim.env.LEARN == nil,
    config = function()
      require("supermaven-nvim").setup({})
    end,
  },
}
