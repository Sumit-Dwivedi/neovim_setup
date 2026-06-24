vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.g.mapleader = " "
vim.g.background = "light"

vim.opt.swapfile = false

-- Navigate vim panes better
vim.keymap.set('n', '<c-k>', ':wincmd k<CR>')
vim.keymap.set('n', '<c-j>', ':wincmd j<CR>')
vim.keymap.set('n', '<c-h>', ':wincmd h<CR>')
vim.keymap.set('n', '<c-l>', ':wincmd l<CR>')

vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>')
vim.wo.number = true

vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "Show Diagnostic Error" })

-- Custom code runner
vim.keymap.set("n", "<leader>r", function()
  -- Get the current file type and name
  local filetype = vim.bo.filetype
  local filename = vim.fn.expand("%")
  local filenoext = vim.fn.expand("%:r")

  -- Save the file before running
  vim.cmd("w")

  if filetype == "python" then
    -- Run python file in a temporary terminal split
    vim.cmd("vsplit | terminal python3 " .. filename)
    vim.cmd("startinsert")
  elseif filetype == "cpp" then
    -- Compile and run C++ in a temporary terminal split
    vim.cmd("vsplit | terminal g++ " .. filename .. " -o " .. " && ./a.out")
    vim.cmd("startinsert")
  else
    print("No runner configured for this filetype!")
  end
end, { desc = "Run Current File" })
