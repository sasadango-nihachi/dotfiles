-- オプション。init.lua から require する。

-- 字下げは4スペース（Python と Markdown の慣例に合わせる）。
-- Makefile や YAML は Neovim 標準の ftplugin が上書きする。
-- リポジトリに .editorconfig があればそちらが優先される。
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
