;;; init-completion.el --- ミニバッファ補完・検索 -*- lexical-binding: t; -*-

;;; Commentary:
;; 旧構成からの置換:
;;   iswitchb（廃止）          → vertico（全ミニバッファで縦型候補表示）
;;   anything / anything-config → consult（C-x a: バッファ・最近のファイル横断）
;;   color-moccur / moccur-edit → consult-line(-multi) + occur-edit / wgrep
;;   anything-match-plugin      → orderless（空白区切り AND 絞り込み）
;;   migemo                     → cmigemo がある場合のみ isearch に適用

;;; Code:

(use-package vertico
  :ensure t
  :init
  (vertico-mode 1)
  :custom
  (vertico-count 15)
  (vertico-cycle t))

(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package marginalia
  :ensure t
  :init
  (marginalia-mode 1))

(use-package consult
  :ensure t
  :bind (("C-x a"   . consult-buffer)       ; 旧 anything
         ("C-x b"   . consult-buffer)
         ("M-o"     . consult-line-multi)   ; 旧 occur-by-moccur（全バッファ検索）
         ("C-M-o"   . consult-line)         ; 旧 anything-c-moccur（現バッファ）
         ("M-y"     . consult-yank-pop)
         ("C-c g"   . consult-grep)
         ("C-c i"   . consult-imenu))
  :custom
  (consult-preview-key '(:debounce 0.2 any))
  (xref-show-xrefs-function #'consult-xref)
  (xref-show-definitions-function #'consult-xref))

;; grep 結果バッファを直接編集して一括置換（旧 moccur-edit 相当）
(use-package wgrep
  :ensure t
  :defer t
  :custom
  (wgrep-auto-save-buffer t))

;; ローマ字のまま日本語を isearch（cmigemo がある環境のみ）
(use-package migemo
  :ensure t
  :if (executable-find "cmigemo")
  :custom
  (migemo-command "cmigemo")
  (migemo-options '("-q" "--emacs"))
  (migemo-coding-system 'utf-8-unix)
  (migemo-user-dictionary nil)
  (migemo-regex-dictionary nil)
  (migemo-dictionary
   (seq-find #'file-exists-p
             '("/opt/homebrew/share/migemo/utf-8/migemo-dict"
               "/usr/local/share/migemo/utf-8/migemo-dict"
               "/usr/share/cmigemo/utf-8/migemo-dict"
               "/usr/share/migemo/utf-8/migemo-dict")))
  :config
  (when migemo-dictionary
    (migemo-init)))

(provide 'init-completion)
;;; init-completion.el ends here
