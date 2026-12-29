-- 画像を Neovim の中で見る。snacks.nvim の image だけを有効にする（snacks のほかの機能は使わない）。
-- 画像のファイル（png・jpg など）を開くと、文字化けの代わりに画像そのものが出る。
--
-- 仕組み: Kitty Graphics Protocol という、端末に画像を描かせる合図を使う。
--   * WezTerm はこの合図に一部だけ対応している。画像のファイルを開いて見るのはできるが、
--     Markdown の本文の中に画像を埋め込んで出す（inline）のはできず、カーソルを画像のリンクに
--     乗せたときに浮いた窓で出る（2026-08 に LazyVim で試したときの結果）
--   * herdr の中でこの合図が WezTerm まで届くかは分かっていない（試して確かめる）
--
-- 依存:
--   * ImageMagick（magick）が要る。brew install imagemagick
--     PNG 以外（jpg・gif・webp・pdf など）は magick で PNG に変換してから出す。
--     snacks の説明には「PNG は magick 無しで出せる」とあるが、今の版は PNG でも画像の大きさを
--     magick identify で調べるので、magick が無いと PNG も「Conversion failed」で出ない
--   * :checkhealth snacks で、端末が対応しているかと magick の有無を確かめられる
return {
  "folke/snacks.nvim",
  lazy = false, -- 画像のファイルを開いたときに横取りするので、起動時に読む（snacks の推奨）
  priority = 1000,
  opts = {
    image = { enabled = true },
  },
}
