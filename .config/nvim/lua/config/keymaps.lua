-- キーの割り当て。init.lua から require する。

-- 矢印キーを封じて hjkl で動く（nvim-bare と同じ）
for _, key in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
  vim.keymap.set({ "n", "i", "v" }, key, "<Nop>")
end

-- - で今のファイルのあるフォルダを netrw で開く。netrw の中の - は親のフォルダへ上がるので、
-- ファイルで - を押すとそのフォルダ、続けて - を押すと上へ上がっていく（oil.nvim も同じ割り当て）。
-- もともとの - （前の行の先頭の文字へ移る）は k と ^ で代わりになる。
vim.keymap.set("n", "-", "<cmd>Ex<cr>")
