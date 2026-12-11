;;; early-init.el --- 起動前設定 -*- lexical-binding: t; -*-

;;; Commentary:
;; GUI フレーム生成前に評価される。UI 要素の無効化と GC 調整のみ行う。

;;; Code:

;; 起動中は GC を抑制し、起動後に戻す
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 32 1024 1024)
                  gc-cons-percentage 0.1)))

;; package.el の初期化は init.el で明示的に行う
(setq package-enable-at-startup nil)

;; ツールバー・スクロールバーは描画前に消す（menu-bar は macOS のみ残す）
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)
(unless (eq system-type 'darwin)
  (push '(menu-bar-lines . 0) default-frame-alist))

(setq frame-inhibit-implied-resize t
      inhibit-startup-screen t)

;;; early-init.el ends here
