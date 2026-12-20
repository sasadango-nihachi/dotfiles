# lazygit 設定（Library/Application Support/lazygit/config.yml）について

管理対象: `~/dotfiles/Library/Application Support/lazygit/config.yml` → `~/Library/Application Support/lazygit/config.yml`（シンボリックリンク）

lazygit 自体の使い方は tank の `~/code/tank/library/hub/tools_hub.md`（hub）から辿る。
ここは設定ファイルの中身の記録。

---

## 置き場とファイルだけのリンク

- macOS の lazygit は `XDG_CONFIG_HOME` が無いと `~/Library/Application Support/lazygit/` を読む（`lazygit --print-config-dir` で確かめられる）。`~/.config` には寄せず、ホームのパスのまま dotfiles に置いた
- 同じフォルダに `state.yml`（最後に開いたリポジトリなどの状態）と `github_pull_requests.json` も置かれるので、`install.sh` の `NESTED_FILES` で `config.yml` だけを扱う

## 縦長の形にする

herdr の左の細い pane で、VS Code の Source Control の欄のように使うための設定。

| 設定 | 値 | 中身 |
|---|---|---|
| `gui.portraitMode` | always | 枠（1〜5）を上に積み、差分を下に出す。既定の auto は幅84列以下・高さ46行以上のときだけ |
| `gui.expandFocusedSidePanel` | true | 選んでいる枠だけ縦に長くする |
| `gui.showCommandLog` | false | git コマンドのログの欄を消す |
| `gui.showBottomLine` | false | 下のキーの案内の行を消す（`?` で見られる） |
| `gui.showRandomTip` | false | 起動したときの使い方の一言を消す |

差分の欄を完全に消す設定は、既定の項目には無い。

## 既定のままにしたもの

- `git.autoFetch: true`: 開いている間、60秒ごとに裏で `git fetch` する。止めるなら `git: { autoFetch: false }`
- `git.autoRefresh: true`: 10秒ごとに手元の変更を読み直す

## 変更するときの注意

- 既定の全項目は `lazygit --config` で見られる。設定は lazygit を開き直すと効く
