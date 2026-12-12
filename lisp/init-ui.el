;;; init-ui.el --- フレーム・テーマ・フォント・モードライン -*- lexical-binding: t; -*-

;;; Code:

;;; フレーム --------------------------------------------------------------

(setq frame-title-format '("%b (%f) %* emacs@" system-name))
(blink-cursor-mode -1)

;; 半透明（旧: Mac / Windows のみ）
(when (memq window-system '(ns mac w32))
  (add-to-list 'default-frame-alist '(alpha . (95 . 75))))

;; 行番号（旧 linum-mode。廃止済みのため display-line-numbers に置換）
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(add-hook 'text-mode-hook #'display-line-numbers-mode)

;;; テーマ ----------------------------------------------------------------

;; 旧 color-theme-subtle-hacker（color-theme は廃止）→ 同梱の暗色テーマ
(load-theme 'modus-vivendi t)

(global-hl-line-mode 1)

;;; 括弧 ------------------------------------------------------------------

(setq show-paren-delay 0
      show-paren-style 'expression)
(show-paren-mode 1)

;;; 空白の可視化（全角空白・タブ・行末空白） --------------------------------

(use-package whitespace
  :hook ((prog-mode text-mode) . whitespace-mode)
  :custom
  (whitespace-style '(face trailing tabs spaces))
  (whitespace-space-regexp "\\(\u3000+\\)")   ; 全角空白のみ強調
  :custom-face
  (whitespace-space    ((t (:background "bisque"))))
  (whitespace-tab      ((t (:background "LemonChiffon2"))))
  (whitespace-trailing ((t (:foreground "SteelBlue" :underline t)))))

;;; モードライン ----------------------------------------------------------

(column-number-mode 1)
(size-indication-mode 1)
(setq display-time-24hr-format t)
(display-time-mode 1)
(ignore-errors (display-battery-mode 1))

(defun my/region-lines-and-chars ()
  "リージョン選択中に行数・文字数を返す."
  (when (use-region-p)
    (format "%d lines, %d chars "
            (count-lines (region-beginning) (region-end))
            (- (region-end) (region-beginning)))))

(setq-default mode-line-format
              (append mode-line-format
                      '((:eval (my/region-lines-and-chars)))))

;;; フォント --------------------------------------------------------------

(defun my/set-fonts (ascii height jp)
  "ASCII フォント ASCII（高さ HEIGHT）と日本語フォント JP を、存在する場合のみ設定."
  (when (find-font (font-spec :family ascii))
    (set-face-attribute 'default nil :family ascii :height height))
  (when (and jp (find-font (font-spec :family jp)))
    (dolist (charset '(japanese-jisx0208 japanese-jisx0212 katakana-jisx0201))
      (set-fontset-font t charset (font-spec :family jp)))
    (add-to-list 'face-font-rescale-alist (cons (regexp-quote jp) 1.2))))

(defun my/setup-fonts (&optional _frame)
  "OS 別のフォント設定."
  (when (display-graphic-p)
    (pcase system-type
      ('darwin     (my/set-fonts "Monaco" 120 "Hiragino Maru Gothic ProN"))
      ('gnu/linux  (my/set-fonts "Andale Mono" 100 "Noto Sans Mono CJK JP"))
      ('windows-nt (my/set-fonts "IPAGothic" 100 nil)))))

(if (daemonp)
    (add-hook 'server-after-make-frame-hook #'my/setup-fonts)
  (my/setup-fonts))

(provide 'init-ui)
;;; init-ui.el ends here
