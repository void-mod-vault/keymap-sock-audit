local quiet = arg[1] == "-q"
local seen, dupes = {}, 0
for _, m in ipairs(vim.api.nvim_get_keymap("n")) do
  if seen[m.lhs] then
    dupes = dupes + 1
  else
    seen[m.lhs] = true
  end
end
if not quiet then print("conflicts=" .. dupes) end