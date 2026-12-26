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

## サイドバーの Claude の行に題を出す

```toml
[ui.sidebar.agents.rows_by_agent]
claude = [["state_icon", "workspace", "tab"], ["terminal_title_stripped"], ["agent"]]
```

- herdr のタブ名は herdr が持つ名前（作るときに入れるか、`prefix` `Shift+t` で変える。入れなければ 1、2 と番号になる）で、Claude Code の `/rename` で付けた題はタブ名にはならない
- Claude Code の題は端末のタイトルとして herdr に届くので、サイドバーのエージェントの行に `terminal_title_stripped` の行を足して見る
- 既定は「状態・workspace・タブ」「エージェント名」の2行。Claude の行だけ、間に題を入れて3行にした（`herdr --default-config` にコメントで入っている例と同じ）

## 通知の音を自分の mp3 にする

```toml
[ui.sound]
path = "../../Music/choma-boo.mp3"
```

- 裏の workspace のエージェントが終わったとき・承認待ちになったときの音を、`~/Music/choma-boo.mp3` にした。`path` はすべての通知音にかかる（終わったときだけは `done_path`、承認待ちだけは `request_path`）
- herdr は `~` を展開しない（`~/Music/...` と書くと `~/.config/herdr/~/Music/...` を探しにいく）。相対パスは、リンク先の dotfiles ではなくリンク元の `~/.config/herdr/` から解決されるので、`../../Music/` が `~/Music/` になる
- 絶対パスにするとホームのフォルダ名が設定に載るので、相対パスで書いた
- 音のファイルは dotfiles に入れていない。ファイルが無い PC では `herdr config check` が `missing sound file ... using default sound` と出し、herdr の既定の音が鳴る

## 変更するときの注意

- 既定の全項目は `herdr --default-config` で見られる
- 書き換えたら `herdr config check` で確かめ、`herdr server reload-config` で動いているサーバーに読み直させる
