-- 配色。kanagawa.nvim（葛飾北斎の「神奈川沖浪裏」の色合い）の dragon。
-- 種類は wave（既定、紺の背景）、dragon（黒に近い背景で落ち着いた色）、lotus（明るい背景）。
-- 変えるときは下の "kanagawa-dragon" を書き換える。:colorscheme kanagawa-wave でその場で見比べられる。
return {
  "rebelot/kanagawa.nvim",
  priority = 1000, -- ほかのプラグインより先に読む（配色は最初に当てたい）
  config = function()
    vim.cmd.colorscheme("kanagawa-dragon")
  end,
}
