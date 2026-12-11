;;; init-keys.el --- グローバルキーバインド -*- lexical-binding: t; -*-

;;; Code:

(when (eq system-type 'darwin)
  (setq mac-option-modifier 'meta))     ; Option を Meta に

(keymap-global-set "C-h"       #'backward-delete-char)  ; BackSpace（ヘルプは F1）
(keymap-global-set "C-c l"     #'toggle-truncate-lines)
(keymap-global-set "C-t"       #'other-window)
(keymap-global-set "M-SPC"     #'expand-abbrev)
(keymap-global-set "C-x C-b"   #'bs-show)
(keymap-global-set "M-g"       #'goto-line)
(keymap-global-set "C-c c"     #'compile)
(keymap-global-set "M-<kanji>" #'ignore)

;; C-x a（旧 anything）/ M-o, C-M-o（旧 color-moccur）は init-completion.el
;; C-c p（旧 flymake ポップアップ）/ <f5>（旧 ctags）は init-prog.el

(provide 'init-keys)
;;; init-keys.el ends here
