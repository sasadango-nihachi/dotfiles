-- オプション。init.lua から require する。

-- leader キーを Space にする（既定は \）。自分で作るキーの頭に付ける前置きのキー。
-- 親指で押せてホームポジションから手が動かない。ノーマルモードの Space（l と同じ「1文字右へ」）は使えなくなる。
-- lazy.nvim がプラグインのキーを登録する前に決める必要があるので、init.lua で lazy より先に読むこのファイルに置く。
vim.g.mapleader = " "
vim.g.maplocalleader = " "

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
-- 長さの違う行の右側に、同じ列でコメントなどを書き足すときに使う
-- （Ctrl+v で下に伸ばし、22| のように書き足す列まで右に広げて A。I だと選択の左端に入る）。
vim.opt.virtualedit = "block"

-- : のあとの Tab 補完の出方。シェル（zsh や bash）の Tab 補完と同じ動きにする。
-- 1回目の Tab は候補に共通する部分まで埋めて一覧を出す（list:longest）。
-- 2回目からは候補を1つずつ埋めて順に送る（full）。
-- 例: memo_apple.md と memo_banana.md があるとき、:e me<Tab> で :e memo_ まで埋まり、b<Tab> で memo_banana.md になる。
-- 既定（"full"）は1回目の Tab ですぐ1つ目の候補を埋める。戻すときはこの行をコメントアウトする。
vim.opt.wildmode = { "list:longest", "full" }
