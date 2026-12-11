;;; init-ruby.el --- Ruby -*- lexical-binding: t; -*-

;;; Commentary:
;; 旧: elisp/ に ruby-mode・inf-ruby・ruby-electric・ruby-block を同梱
;;   ruby-mode    → Emacs 同梱版
;;   inf-ruby     → MELPA 版
;;   ruby-electric→ MELPA 版
;;   ruby-block   → 廃止。同梱 ruby-mode は SMIE ベースのため show-paren-mode が
;;                  do/end の対応を強調表示する
;; ruby-mode-hook 内で font-lock face をグローバルに上書きしていた設定はテーマと
;; 衝突するため削除。
;; Ruby LSP を使う場合は M-x eglot で ruby-lsp / solargraph に接続できる。

;;; Code:

(use-package ruby-mode
  :defer t
  :custom
  ;; 旧 ruby-deep-indent-paren-style は SMIE 版では無効のため削除
  (ruby-insert-encoding-magic-comment nil))

(use-package inf-ruby
  :ensure t
  :hook (ruby-mode . inf-ruby-minor-mode))

(use-package ruby-electric
  :ensure t
  :hook (ruby-mode . ruby-electric-mode)
  :config
  ;; electric-pair と二重に括弧が入るのを防ぐ
  (add-hook 'ruby-electric-mode-hook
            (lambda () (electric-pair-local-mode -1))))

(provide 'init-ruby)
;;; init-ruby.el ends here
