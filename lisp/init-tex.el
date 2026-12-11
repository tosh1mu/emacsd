;;; init-tex.el --- LaTeX（YaTeX） -*- lexical-binding: t; -*-

;;; Commentary:
;; 旧: elisp/yatex を同梱 → MELPA の yatex に移行。設定値は旧 14-yatex.el を継承。

;;; Code:

(use-package yatex
  :ensure t
  :mode ("\\.tex\\'" . yatex-mode)
  :init
  (setq YaTeX-kanji-code 4              ; 4 = UTF-8
        YaTeX-use-font-lock t
        YaTeX-use-LaTeX2e t
        ;; 旧設定を継承（platex 系）。upLaTeX / LuaLaTeX へ移行する場合は以下を変更
        tex-command "platex"
        bibtex-command "pbibtex"
        dviprint-command-format "dvipdfmx %s"))

(provide 'init-tex)
;;; init-tex.el ends here
