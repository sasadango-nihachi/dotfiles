# herdr 設定（.config/herdr/config.toml）について

管理対象: `~/dotfiles/.config/herdr/config.toml` → `~/.config/herdr/config.toml`（シンボリックリンク）

herdr 自体の使い方は tank の `~/code/tank/library/hub/tools_hub.md`（hub）から辿る。
ここは設定ファイルの中身の記録。

---

## ファイルだけをリンクする

`~/.config/herdr/` には、herdr が動かすソケット（`herdr.sock` など）・ログ・`session.json`（開いている workspace の記録）も置かれる。
ディレクトリごとリンクするとこれらが dotfiles に入るので、`install.sh` の `NESTED_FILES` で `config.toml` だけを扱う。

## prefix を Ctrl+a にする

```toml
[keys]
prefix = "ctrl+a"
```

- 既定の `Ctrl+b` は Neovim の「1ページ上」とかぶる。herdr の中で Neovim を使うので変えた
- `Ctrl+a` は zsh の「行頭へ」と、Neovim の「カーソルの数を1増やす」を herdr が先に取る
- WezTerm の leader は `Ctrl+g`（`docs/wezterm/wezterm_config.md`）なのでかぶらない

## 変更するときの注意

- 既定の全項目は `herdr --default-config` で見られる
- 書き換えたら `herdr config check` で確かめ、`herdr server reload-config` で動いているサーバーに読み直させる
