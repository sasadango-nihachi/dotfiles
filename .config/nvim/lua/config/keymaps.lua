-- キーの割り当て。init.lua から require する。

-- 矢印キーを封じて hjkl で動く（nvim-bare と同じ）
for _, key in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
  vim.keymap.set({ "n", "i", "v" }, key, "<Nop>")
end
