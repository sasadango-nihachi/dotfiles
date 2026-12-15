-- オプション。init.lua から require する。

-- 字下げは4スペース（Python と Markdown の慣例に合わせる）。
-- Makefile や YAML は Neovim 標準の ftplugin が上書きする。
-- リポジトリに .editorconfig があればそちらが優先される。
vim.opt.tabstop = 4      -- タブ文字を何マスで表示するか
vim.opt.shiftwidth = 4   -- >> や自動の字下げで1段に入れる幅
vim.opt.softtabstop = 4  -- Tab と BackSpace で動く幅（スペースでもタブのように1段ずつ消える）
vim.opt.expandtab = true -- Tab キーでタブ文字ではなくスペースを入れる

-- 行番号。カーソル行は本当の番号、ほかの行はカーソルからの距離（d4j の 4 を画面で読む）
vim.opt.number = true
vim.opt.relativenumber = true

-- ヤンクを macOS のクリップボードと共有する（yy のあと他のアプリで Cmd+v、ブラウザでコピーしたものを p）。
-- 消したもの（dd、x、ciw）もクリップボードに入るので、外でコピーしたあとに dd すると上書きされる。
-- 避けるときは貼ってから消すか、"_dd（ブラックホールレジスタ、どこにも残さない）で消す。
-- やめるときはこの行をコメントアウトする。外とやり取りするときだけ "+ を付ける素の Vim の流儀になる
-- （"+yy でクリップボードにヤンク、"+p でクリップボードから貼る。毎回2打鍵増える）。
vim.opt.clipboard = "unnamedplus"

-- 矩形選択（Ctrl+v）のときだけ、文字の無い行末の先までカーソルを動かせる。
-- 長さの違う行の右側に、同じ列でコメントなどを書き足すときに使う（Ctrl+v で下に伸ばして I）。
vim.opt.virtualedit = "block"
