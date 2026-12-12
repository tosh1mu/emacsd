# emacsd

個人用 Emacs 設定。対象は Emacs 29.1 以降（Emacs 29.3 / 30.2 / 31.1 で起動確認）。

## 導入

```sh
git clone https://github.com/tosh1mu/emacsd.git ~/.emacs.d
cp ~/.emacs.d/local.el.example ~/.emacs.d/local.el   # 任意: マシン固有設定
```

初回起動時に GNU ELPA / NonGNU ELPA / MELPA から必要パッケージが自動インストールされる。

## 構成

| ファイル | 内容 |
|---|---|
| `early-init.el` | GC 調整、ツールバー等の事前無効化 |
| `init.el` | package.el / use-package 初期化、各モジュール読込 |
| `lisp/init-core.el` | 言語・文字コード、基本動作、自動保存、履歴 |
| `lisp/init-ui.el` | テーマ、行番号、空白可視化、モードライン、フォント |
| `lisp/init-keys.el` | グローバルキーバインド |
| `lisp/init-completion.el` | vertico / orderless / marginalia / consult / migemo |
| `lisp/init-ime.el` | 日本語入力（Linux: mozc）、IME 状態のカーソル色 |
| `lisp/init-prog.el` | flymake、eglot、C/C++、タグ（ggtags / ctags） |
| `lisp/init-tex.el` | YaTeX |
| `lisp/init-ruby.el` | ruby-mode、inf-ruby、ruby-electric |
| `lisp/init-claude.el` | Claude Code 連携（claude-code-ide.el、端末は eat） |
| `local.el` | マシン固有設定（git 管理外、`local.el.example` 参照） |
| `custom.el` | M-x customize の保存先（git 管理外） |

## 外部コマンド（任意）

存在する場合のみ有効化される。

- `clangd`: C/C++ で eglot（LSP）を使用。ない場合は `gcc`/`g++ -fsyntax-only` で flymake
- `global`: ggtags
- `ctags`（Universal Ctags）: `<f5>` で TAGS 生成
- `cmigemo`: isearch のローマ字検索
- `mozc_emacs_helper`（Linux）: Mozc 入力
- `claude`（Claude Code CLI）: claude-code-ide.el を GitHub から自動導入し有効化
- `aspell` / `hunspell`: プログラム中コメントのスペルチェック

## 主なキーバインド

| キー | コマンド |
|---|---|
| `C-h` | 後退削除（ヘルプは `F1`） |
| `C-t` | 次のウィンドウ |
| `C-x a` / `C-x b` | `consult-buffer`（バッファ・最近のファイル） |
| `M-o` / `C-M-o` | `consult-line-multi`（全バッファ）/ `consult-line`（現バッファ） |
| `C-c g` / `C-c i` | `consult-grep` / `consult-imenu` |
| `C-c p` | flymake 診断一覧 |
| `M-n` / `M-p` | 次／前の flymake エラー |
| `C-c c` | `compile` |
| `C-c l` | 折り返し切替 |
| `<f5>` | ctags -e -R で TAGS 更新 |
| `C-<f7>` | Mozc 単語登録 |
| `C-c C-'` / `C-c '` | Claude Code メニュー（起動・プロンプト送信・再開等） |
