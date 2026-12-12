;;; init-claude.el --- Emacs から Claude Code を操作 -*- lexical-binding: t; -*-

;;; Commentary:
;; claude-code-ide.el を使用。Claude Code CLI（claude）を Emacs 内ターミナルで起動し、
;; MCP 経由で以下を Claude Code に渡す:
;;   - 編集中ファイル・選択範囲・診断（flymake）
;;   - 変更提案を ediff で表示し、Emacs 側で採否を決定
;;   - xref / imenu / project 等の Emacs 機能（claude-code-ide-emacs-tools-setup）
;; 前提: claude コマンドが PATH 上にあること（ない環境では何もしない）。
;; 端末バックエンド: eat（純 Elisp。vterm のようなネイティブモジュールのビルド不要）。
;; 配布: MELPA 未登録のため package-vc で GitHub から導入する。

;;; Code:

(use-package eat
  :ensure t
  :defer t)

(when (and (executable-find "claude")
           (not (package-installed-p 'claude-code-ide)))
  ;; Emacs 29 の use-package は :vc 非対応のため package-vc を直接使う
  (package-vc-install "https://github.com/manzaltu/claude-code-ide.el"))

(use-package claude-code-ide
  :if (package-installed-p 'claude-code-ide)
  :bind (("C-c C-'" . claude-code-ide-menu)   ; GUI 用
         ("C-c '"   . claude-code-ide-menu))  ; 端末（-nw）でも押せる代替
  :custom
  (claude-code-ide-terminal-backend 'eat)
  (claude-code-ide-use-side-window t)
  (claude-code-ide-window-side 'right)
  :config
  (claude-code-ide-emacs-tools-setup))

(provide 'init-claude)
;;; init-claude.el ends here
