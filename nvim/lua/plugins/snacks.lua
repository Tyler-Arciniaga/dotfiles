return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        -- This ensures your excluded patterns apply globally to all picker actions
        exclude = { "node_modules", ".git", "target" },
      },
    },
    keys = {
      -- Override the default "Find Files" shortcut to include hidden and ignored files
      {
        "<leader><space>",
        function()
          Snacks.picker.files({
            hidden = true,
            ignored = true,
          })
        end,
        desc = "Find Files (Include Hidden/Ignored)",
      },
    },
  },
}
