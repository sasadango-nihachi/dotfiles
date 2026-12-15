-- Markdown の表示。render-markdown.nvim は、編集しているバッファそのものの見出し・表・コード・
-- チェックボックスを装飾して表示する（別ウィンドウのプレビューではない。Obsidian の Live Preview に近い）。
--
-- 前提:
--   * Treesitter の markdown と markdown_inline の解析器。Neovim 本体に同梱されているので nvim-treesitter は要らない
--   * 見出しやチェックボックスの記号に Nerd Font を使う。WezTerm は HackGen Console NF なので出る
--   * コードブロックの言語のアイコンは mini.icons か nvim-web-devicons があれば出る（今は入れていない）
return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" }, -- Markdown を開いたときだけ読む
  opts = {
    -- 装飾するモード。n=ノーマル、c=コマンド、t=ターミナル。
    -- i（挿入）を入れていないので、i を押すとバッファ全体が素の Markdown に戻り、抜けると装飾が戻る。
    -- 読むときは装飾、書くときは素、という切り替えになる。日本語の表は装飾したまま編集すると罫線がずれやすい。
    -- 全モードで装飾したままにするなら true にする。そのときはカーソル行だけ素の記法が出る（anti_conceal）。
    render_modes = { "n", "c", "t" },

    -- - [ ] と - [x] をチェックボックスの記号で表示する。
    -- tank の paper-search や dividend-screening の出力が - [ ] のリストなので有効にしておく。
    checkbox = { enabled = true },

    -- 表の本文の行のあいだにも横線を引く（既定は false で、外枠と列の縦線と見出しの下の線だけ）。
    -- 行の区切りが見えて表らしくなる代わりに、表が縦に長くなる。
    -- 画面より広い表をセルの中で折り返す wrap = true は既定のまま。
    pipe_table = { grid = true },
  },
}
