# Neovim 設定（.config/nvim）について

管理対象: `~/dotfiles/.config/nvim` → `~/.config/nvim`（ディレクトリごとシンボリックリンク）

使い方・キー一覧は tank の `~/code/tank/library/hub/editor_hub.md`（hub）から辿る。ここは設定の中身の記録。

**ディストリビューション（LazyVim）は使わない。** プラグインマネージャの lazy.nvim だけを入れ、
必要なプラグインを `lua/plugins/` に1つずつ足していく。

LazyVim を使っていたときの構成の最後の状態は **`c207f26`**。設定のコードはそのコミットの
`.config/nvim/`、それぞれの設定の理由はそのコミットのこのファイルにある。

```bash
git show c207f26:.config/nvim/lua/config/keymaps.lua
git show c207f26:docs/nvim/nvim_config.md
```

---

## 構成

```
.config/nvim/
  init.lua              -- config.options、config.lazy、config.keymaps の順に読む
  lua/
    config/
      options.lua       -- オプション（下記）
      lazy.lua          -- lazy.nvim のブートストラップと spec
      keymaps.lua       -- キーの割り当て（下記）
    plugins/            -- プラグインの定義（1プラグイン1ファイル）
      init.lua          -- 空の定義（下記）
      colorscheme.lua   -- 配色（kanagawa.nvim の dragon）
      markdown.lua      -- Markdown の表示（render-markdown.nvim）
  after/
    ftplugin/           -- ファイルの種類ごとの設定（下記）
      javascript.lua
```

- `require("config.lazy")` は `lua/config/lazy.lua` を読む。`lua/` の下は `require` で読める場所
- `lua/plugins/` の下の `.lua` は、lazy.nvim の `{ import = "plugins" }` がまとめて読む
- LazyVim のときは `lua/config/` の `options` `keymaps` `autocmds` を LazyVim が自動で読んでいた。
  今は誰も読まないので、足すときは `init.lua` に `require("config.options")` のように書く

## lazy.lua

lazy.nvim が無ければ git clone する公式のブートストラップ入り。**別環境では
`nvim` を起動するだけ**で lazy.nvim と、`lua/plugins/` に書いたプラグインが揃う。

## options.lua

| オプション | 値 | 理由 |
|---|---|---|
| `mapleader` `maplocalleader` | Space | 親指で押せる。lazy.nvim より先に決める必要があるので options.lua に置く |
| `tabstop` `shiftwidth` `softtabstop` | 4 | 主に書く Python と Markdown の慣例が4スペース |
| `expandtab` | true | 字下げをスペースで入れる |
| `number` `relativenumber` | true | カーソル行は本当の行番号、ほかの行はカーソルからの距離。`d4j` の 4 を数えずに画面で読む |
| `clipboard` | `unnamedplus` | ヤンクを macOS のクリップボードと共有する。消したもの（`dd` など）も入るので、外でコピーしたものが上書きされる。やめ方はコメントに書いてある |
| `virtualedit` | `block` | 矩形選択のときだけ、文字の無い行末の先までカーソルを動かせる。右側に同じ列で書き足すため |
| `wildmode` | `list:longest,full` | `:` のあとの Tab 補完をシェルと同じ動きにする。1回目は共通の部分まで埋めて一覧を出し、2回目から候補を順に送る |

- タブが決まりの Makefile、2スペースが慣例の YAML は、Neovim 標準の ftplugin が上書きする
- リポジトリに `.editorconfig` があれば、Neovim が標準で読んでそちらを優先する
- 既存のファイルは開いただけでは書き換わらない。タブ文字で字下げしてあるファイルを直すと、スペースが混ざる

## after/ftplugin/（ファイルの種類ごとの設定）

`after/ftplugin/<種類>.lua` は、そのファイルの種類を開いたときに Neovim 標準の ftplugin のあとで読まれる。
`vim.opt_local` で、そのバッファだけに効かせる。種類は `:set ft?` で確かめる（拡張子ではなく filetype の名前）。

| ファイル | 中身 |
|---|---|
| `javascript.lua` | 字下げを2スペースにする（Prettier の既定に合わせる）。種類ごとに変える例として置いている。TypeScript（`typescript`）は別の種類なので4のまま |

`.editorconfig` があれば、こちらより優先される。

## keymaps.lua

| キー | モード | 内容 |
|---|---|---|
| 矢印キー（上下左右） | ノーマル・ビジュアル | 何もしない（`<Nop>`）。hjkl で動く練習のため。挿入モードでは書きながら少し動けるように残す |
| `-` | ノーマル | 今のファイルのあるフォルダを netrw で開く（netrw の中では親のフォルダへ上がる） |
| Enter | ノーマル（Markdown） | カーソル行のチェックボックスを切り替える。無い行では元の Enter |
| `gx` | ノーマル | カーソル行の最初の URL をブラウザで開く |

## plugins/

| ファイル | プラグイン | 内容 |
|---|---|---|
| `colorscheme.lua` | rebelot/kanagawa.nvim | 配色。葛飾北斎の「神奈川沖浪裏」の色合い。黒に近い背景の dragon を使う（ほかに wave、lotus）。`priority = 1000` でほかのプラグインより先に読む |
| `markdown.lua` | MeanderingProgrammer/render-markdown.nvim | Markdown をバッファの中で装飾して表示する。挿入モードでは素に戻す（`render_modes`）。チェックボックスも装飾する。表は本文の行のあいだにも横線を引く（`pipe_table.grid`）。解析器は Neovim 本体に同梱のものを使う。記号は Nerd Font（HackGen Console NF） |
| `image.lua` | folke/snacks.nvim（image だけ有効） | 画像のファイルを開くと、画像そのものを出す（Kitty Graphics Protocol）。WezTerm は Markdown の本文の中には埋め込めず、浮いた窓で出る。herdr の中で出るかは未確認。ImageMagick（`magick`）が要る（PNG も大きさを調べるのに使う。PNG 以外は変換にも使う） |

## plugins/init.lua（空の定義）

`lua/plugins/` に定義が1つも無いと、lazy.nvim が `No specs found for module "plugins"` で止まる。
それを避けるために `return {}` だけのファイルを置いている。プラグインを足したあとも残してよい。

## lazy-lock.json

プラグインのバージョン固定のファイル。`~/.gitignore_global` で `lazy-lock.json` を除外しているため、
**git では管理されていない**（`.config/nvim/.gitignore` のコメントは「管理する」としているが、
グローバルの除外が優先されている）。

## nvim-bare（実験用の最小構成）

`~/.config/nvim-bare/init.lua`（45行）。プラグインの無い素の Neovim。
「この挙動はプラグインや自分の設定のせいか、Neovim 本体か」を切り分けるための実験室。

```bash
NVIM_APPNAME=nvim-bare nvim    # alias: nvb
```

`NVIM_APPNAME` は Neovim が設定ディレクトリ名を切り替える環境変数。
`~/.config/<name>` と `~/.local/share/<name>` が別々に使われるので、
本番の設定・プラグインを一切汚さずに試せる。

## 変更するときのメモ

- プラグインを足すときは `lua/plugins/<名前>.lua` を1つ作り、`return { "作者/名前", opts = {...}, keys = {...} }` の形で書く
- オプション・キー・autocmd を足すときは `lua/config/` にファイルを作り、`init.lua` から `require` する
- 消したプラグインは `:Lazy clean` で `~/.local/share/nvim/lazy/` から消える
- 使い方の記録は tank の memo（`library/hub/editor_hub.md` から辿る）に、設定の意図はこのファイルに

## この設定が外部に依存しているもの

今は `git`（lazy.nvim の clone）だけ。
