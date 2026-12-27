-- キーの割り当て。init.lua から require する。

-- 矢印キーを封じて hjkl で動く（nvim-bare と同じ）。
-- 挿入モードだけは矢印キーを残す（書きながら1〜2文字動くたびに Esc で抜けなくて済むように）。
for _, key in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
  vim.keymap.set({ "n", "v" }, key, "<Nop>")
end

-- - で今のファイルのあるフォルダを netrw で開く。netrw の中の - は親のフォルダへ上がるので、
-- ファイルで - を押すとそのフォルダ、続けて - を押すと上へ上がっていく（oil.nvim も同じ割り当て）。
-- もともとの - （前の行の先頭の文字へ移る）は k と ^ で代わりになる。
vim.keymap.set("n", "-", "<cmd>Ex<cr>")

-- <leader>e（スペース → e）で、左に細い netrw をツリーの形で開く。もう一度押すと閉じる（:Lexplore は開閉を兼ねる）。
-- そこで開いたファイルは右の元のウィンドウに出る。ツリーの形はこのキーで開くときだけで、- で開く netrw は今の形のまま。
vim.keymap.set("n", "<leader>e", function()
  -- 戻す値。netrw は後で g:netrw_liststyle などを読むので、消さずに既定の値（0 と 50）を入れて戻す
  local prev_style, prev_size = vim.g.netrw_liststyle or 0, vim.g.netrw_winsize or 50
  vim.g.netrw_liststyle = 3 -- 3 = ツリーの形（i で切り替わる4つの形の最後）
  vim.g.netrw_winsize = -30 -- 幅。マイナスは列の数で30列、プラスだと画面の何%か（既定は50%で半分を使う）
  vim.cmd("Lexplore")
  vim.g.netrw_liststyle, vim.g.netrw_winsize = prev_style, prev_size
end, { desc = "左にファイルツリー（netrw）を開閉" })

-- Markdown のチェックボックス。ノーマルモードの Enter で、カーソル行の [ ] と [x] を切り替える（[?] は [x] にする）。
-- チェックボックスの無い行では、もともとの Enter（次の行の先頭の文字へ移る）のまま。
local function md_toggle_checkbox()
  local line = vim.api.nvim_get_current_line()
  local new, n = line:gsub("^(%s*[-*+] )%[[xX]%]", "%1[ ]", 1)
  if n == 0 then
    new, n = line:gsub("^(%s*[-*+] )%[[ ?]%]", "%1[x]", 1)
  end
  if n == 0 then
    vim.cmd("normal! +")
    return
  end
  vim.api.nvim_set_current_line(new)
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("my_markdown_checkbox", { clear = true }),
  pattern = "markdown",
  callback = function(ev)
    vim.keymap.set("n", "<CR>", md_toggle_checkbox, { buffer = ev.buf, silent = true, desc = "チェックボックスの切り替え" })
  end,
})

-- gx で、カーソル行の最初の URL をブラウザで開く。標準の gx はカーソルを URL の上に置く必要があるが、
-- render-markdown が URL を隠すので、行の文字から拾う。URL が無い行では、カーソル下のファイル名や URL を開く。
vim.keymap.set("n", "gx", function()
  local line = vim.api.nvim_get_current_line()
  local url = line:match("%]%((https?://[^)%s]+)%)") or line:match("(https?://[^%s)\"'<>%]]+)")
  if url then
    vim.ui.open(url)
    return
  end
  local cfile = vim.fn.expand("<cfile>")
  if cfile:match("^%w+://") or vim.fn.filereadable(cfile) == 1 or vim.fn.isdirectory(cfile) == 1 then
    vim.ui.open(cfile)
  else
    vim.notify("この行にリンクがありません", vim.log.levels.WARN)
  end
end, { silent = true, desc = "行のリンクをブラウザで開く" })
