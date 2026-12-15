-- 配色。kanagawa.nvim（葛飾北斎の「神奈川沖浪裏」の色合い）の dragon。
-- 変えるときは、使う1行だけをコメントから外す。:colorscheme kanagawa-wave のように打てばその場で見比べられる。
return {
  "rebelot/kanagawa.nvim",
  priority = 1000, -- ほかのプラグインより先に読む（配色は最初に当てたい）
  config = function()
    -- vim.cmd.colorscheme("kanagawa-wave")   -- 既定。紺の背景に、くすんだ青、黄、赤。浮世絵の藍色に近い
    vim.cmd.colorscheme("kanagawa-dragon") -- wave より暗く、黒に近い背景で色も落ち着いている
    -- vim.cmd.colorscheme("kanagawa-lotus")  -- 明るい背景（ライトテーマ）
  end,
}
