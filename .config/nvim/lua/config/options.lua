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

-- 行番号。全部の行に本当の行番号を出す。見えている行へは 77G や :77 で飛ぶ。
-- relativenumber（カーソルからの距離を出す。d4j の 4 を画面で読める）は、行番号で飛ぶのに邪魔なので使わない
vim.opt.number = true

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

-- :find でサブフォルダの中まで探す（既定の ".,," は今いるフォルダだけを見る）。
-- 例: :find opt<Tab> で lua/config/options.lua が候補に出る。:find *conf* のように * も使える。
-- node_modules や .git の中まで探すので、大きいリポジトリでは遅い。困ったら findfunc と fd に替える。
vim.opt.path:append("**")

-- :find や :e の Tab 補完で、候補から除くファイルとフォルダ（ビルドの結果、パッケージ、キャッシュ）。
-- 見つかった候補をあとから除くだけで、探すときには中も辿るので速くはならない。
-- 名前が . で始まるフォルダ（.venv や .mypy_cache）は ** が中に入らないので、書かなくても候補に出ない。
-- target、dist、build はありふれた名前なので、手で書いたファイルをこの名前のフォルダに置くと候補から消える。
-- 除いたフォルダの中も、名前を全部打てば :e で開ける。
vim.opt.wildignore:append({
  "*/node_modules/*", -- npm、pnpm、yarn のパッケージ
  "*/target/*", -- cargo（Rust）のビルドの結果。dbt がコンパイルした SQL と manifest.json もここに入る
  "*/dbt_packages/*", -- dbt deps で入れたパッケージ
  "*/dbt_modules/*", -- 同じく（dbt の古い版での名前）
  "*/__pycache__/*", -- Python のバイトコードのキャッシュ
  "*.pyc", -- 同じく（__pycache__ の外に出ることがある）
  "*/dist/*", -- 配布用にビルドしたもの（Vite、Python のパッケージ作成など）
  "*/build/*", -- ビルドの結果
  "*/.venv/*", -- uv の仮想環境（無くても候補には出ないが、意図を残すために書く）
  "*/.git/*", -- git の中身（同上）
})

-- 長い行の折り返し。折り返した行の頭を元の行の字下げにそろえ、英単語の途中では折り返さない（表示だけで、ファイルは変わらない）
vim.opt.breakindent = true
vim.opt.linebreak = true

-- 下のステータスラインに出すもの。左から、ファイル名、ヘルプやプレビューの印、変更の印、読み取り専用の印。
-- 右に、引数の一覧の位置（nvim ideas/memo/2026* のように2つ以上渡したときだけ [3/54]）、行と列、画面の位置（Top/Bot/All/何%）。
-- 既定のステータスラインには引数の一覧の位置が出ない（]a で移った直後と Ctrl+g のときだけ、メッセージの行に (3 of 54) と出る）。
-- 既定に戻すときはこの行をコメントアウトする（既定は LSP の診断の数なども出すが、今は LSP を入れていない）。
vim.o.statusline = [[%<%f %h%w%m%r%=%{argc() > 1 ? '[' . (argidx() + 1) . '/' . argc() . '] ' : ''}%-14.(%l,%c%V%) %P]]
