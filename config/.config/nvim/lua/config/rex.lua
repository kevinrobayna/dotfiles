-- Move between nvim splits and Rex panes with ctrl+h/j/k/l, like
-- vim-tmux-navigator. Rex hands these keys to nvim (the `navigate` action in
-- rex/init.lua); at the edge of the editor, nvim passes focus back to Rex.
local M = {}

local wincmds = { left = "h", down = "j", up = "k", right = "l" }

-- Focus the Rex pane in `direction`, if nvim runs inside Rex.
function M.focus_pane(direction)
  if vim.env.REX_BLOCK then
    vim.system({ "rex", "focus", direction, "-s", vim.env.REX_BLOCK })
  end
end

-- Move to the split in `direction`, or to the Rex pane past the edge.
function M.navigate(direction)
  local win = vim.api.nvim_get_current_win()
  vim.cmd.wincmd(wincmds[direction])
  if vim.api.nvim_get_current_win() == win then
    M.focus_pane(direction)
  end
end

return M
