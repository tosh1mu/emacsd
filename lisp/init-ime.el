;;; init-ime.el --- 日本語入力 -*- lexical-binding: t; -*-

;;; Commentary:
;; 旧 ibus.el（開発終了・現行 Emacs で動作不可）を廃止し、Linux では
;; mozc.el（mozc_emacs_helper 経由）を使う。macOS / Windows は OS の IME を使う。
;; カーソル色: IME OFF=赤 / ON=緑（旧 05-color.el の設定を継承）。

;;; Code:

(defun my/ime-cursor-on ()  (set-cursor-color "green"))
(defun my/ime-cursor-off () (set-cursor-color "red"))

(add-hook 'input-method-activate-hook   #'my/ime-cursor-on)
(add-hook 'input-method-deactivate-hook #'my/ime-cursor-off)
(add-hook 'after-init-hook #'my/ime-cursor-off)

(defun my/mozc-word-register ()
  "Mozc の単語登録ダイアログを開く."
  (interactive)
  (let ((tool (seq-find #'file-executable-p
                        '("/usr/lib/mozc/mozc_tool"
                          "/usr/libexec/mozc/mozc_tool"
                          "/usr/lib/x86_64-linux-gnu/mozc/mozc_tool"))))
    (if tool
        (start-process "mozc-tool" nil tool "--mode=word_register_dialog")
      (user-error "mozc_tool が見つからない"))))

(use-package mozc
  :ensure t
  :if (and (eq system-type 'gnu/linux)
           (executable-find "mozc_emacs_helper"))
  :demand t                             ; input method 登録のため即時ロード
  :custom
  (default-input-method "japanese-mozc")
  (mozc-candidate-style 'echo-area)
  :config
  (keymap-global-set "C-<f7>" #'my/mozc-word-register))

(provide 'init-ime)
;;; init-ime.el ends here
