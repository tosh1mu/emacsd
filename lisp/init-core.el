;;; init-core.el --- 言語・文字コード・基本動作 -*- lexical-binding: t; -*-

;;; Code:

;;; 言語・文字コード ------------------------------------------------------

(set-language-environment "Japanese")
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)

(cond
 ;; macOS: 濁点分離（NFD）ファイル名を正規化
 ((eq system-type 'darwin)
  (require 'ucs-normalize)
  (setq file-name-coding-system 'utf-8-hfs
        locale-coding-system 'utf-8-hfs))
 ;; Windows: ファイル名・ロケールは cp932
 ((eq system-type 'windows-nt)
  (setq file-name-coding-system 'cp932
        locale-coding-system 'cp932)))

;; macOS GUI ではシェルの PATH を引き継ぐ（旧 /usr/texbin 等の手動設定を置換）
(use-package exec-path-from-shell
  :ensure t
  :if (and (eq system-type 'darwin) (display-graphic-p))
  :config
  (exec-path-from-shell-initialize))

;; Emacs 31 以降: lexical-binding 未宣言の外部パッケージ（yatex 等）の警告を抑止
(require 'warnings)
(add-to-list 'warning-suppress-log-types '(files missing-lexbind-cookie))

;;; 基本動作 --------------------------------------------------------------

(setq inhibit-startup-message t
      initial-scratch-message nil
      visible-bell t
      font-lock-maximum-decoration t
      make-backup-files nil         ; バックアップファイルを作らない
      auto-save-default nil         ; #file# 形式の自動保存を作らない
      create-lockfiles nil
      diff-switches "-u"
      select-enable-clipboard t
      use-short-answers t           ; yes/no → y/n
      require-final-newline t)

(setq-default tab-width 4
              line-spacing 1)

(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)
(put 'set-goal-column 'disabled nil)

;; 旧 auto-save-buffers.el 相当: アイドル時に訪問中ファイルを上書き保存
(setq auto-save-visited-interval 1)
(auto-save-visited-mode 1)

;; 外部エディタによる変更を自動反映（旧 C モード限定 → 全バッファ）
(global-auto-revert-mode 1)

;; 履歴・位置の保存
(savehist-mode 1)
(save-place-mode 1)
(recentf-mode 1)
(setq recentf-max-saved-items 500)

(provide 'init-core)
;;; init-core.el ends here
