;;; init-prog.el --- プログラミング共通・C/C++ -*- lexical-binding: t; -*-

;;; Commentary:
;; 旧構成からの置換:
;;   flymake 0.4 + g++ 手書きバックエンド + popup → 同梱 flymake
;;     （clangd があれば eglot 経由、なければ同梱 flymake-cc で g++ -fsyntax-only）
;;   gtags.el → global があれば ggtags、なければ eglot / etags の xref
;;   ctags.el → 同梱 etags + 下記 my/ctags-update（<f5>）

;;; Code:

;;; 共通 ------------------------------------------------------------------

(add-hook 'prog-mode-hook #'electric-pair-local-mode)
(when (seq-some #'executable-find '("aspell" "hunspell" "ispell"))
  (add-hook 'prog-mode-hook #'flyspell-prog-mode))

;;; flymake ---------------------------------------------------------------

(use-package flymake
  :bind (:map flymake-mode-map
         ("C-c p" . flymake-show-buffer-diagnostics) ; 旧: 現在行のエラーをポップアップ
         ("M-n"   . flymake-goto-next-error)
         ("M-p"   . flymake-goto-prev-error))
  :custom
  (flymake-no-changes-timeout 0.5))

;;; eglot（LSP） ----------------------------------------------------------

(use-package eglot
  :defer t
  :custom
  (eglot-autoshutdown t)
  (eglot-events-buffer-config '(:size 0 :format full)))

(defun my/c-flymake-or-eglot ()
  "clangd があれば eglot、なければ g++ による flymake を有効にする."
  (if (executable-find "clangd")
      (eglot-ensure)
    (setq-local flymake-cc-command
                (if (derived-mode-p 'c++-mode)
                    '("g++" "-Wall" "-Wextra" "-fsyntax-only" "-x" "c++" "-")
                  '("gcc" "-Wall" "-Wextra" "-fsyntax-only" "-x" "c" "-")))
    (add-hook 'flymake-diagnostic-functions #'flymake-cc nil t)
    (flymake-mode 1)))

;;; C / C++ ---------------------------------------------------------------

(defun my/c-mode-common-setup ()
  "C/C++ 共通設定（旧 13-c-mode.el を整理）."
  (c-set-style "gnu")
  (c-toggle-hungry-state 1)             ; 欲張り削除
  (setq c-basic-offset 2
        tab-width 4
        indent-tabs-mode t
        comment-column 40
        c-tab-always-indent t)
  (setq c-hanging-braces-alist
        '((brace-list-open after before)
          (substatement-open after)
          (block-close . c-snug-do-while)))
  (c-set-offset 'innamespace 0)
  (c-set-offset 'arglist-close 0)
  (c-set-offset 'comment-intro 0)
  (setq-local dabbrev-case-fold-search nil
              dabbrev-case-replace nil))

(use-package cc-mode
  :defer t
  :hook ((c-mode-common . my/c-mode-common-setup)
         (c-mode        . my/c-flymake-or-eglot)
         (c++-mode      . my/c-flymake-or-eglot)))

;;; タグジャンプ ----------------------------------------------------------

(use-package ggtags
  :ensure t
  :if (executable-find "global")
  :hook (c-mode-common . ggtags-mode))

(setq tags-revert-without-query t)

(defun my/ctags-update ()
  "プロジェクトルート（なければ現在のディレクトリ）で ctags -e -R を実行する."
  (interactive)
  (unless (executable-find "ctags")
    (user-error "ctags が見つからない"))
  (let* ((proj (project-current))
         (default-directory (if proj (project-root proj) default-directory)))
    (call-process "ctags" nil nil nil "-e" "-R")
    (visit-tags-table (expand-file-name "TAGS") t)
    (message "TAGS を更新: %s" default-directory)))

(keymap-global-set "<f5>" #'my/ctags-update)

(provide 'init-prog)
;;; init-prog.el ends here
