;;; init.el --- Emacs 設定エントリポイント -*- lexical-binding: t; -*-

;;; Commentary:
;; 対象: Emacs 29.1 以降（use-package 同梱版）。Emacs 30 で動作確認。
;; 構成:
;;   early-init.el        GC 調整・UI 要素の事前無効化
;;   init.el              パッケージ管理の初期化と各モジュールの読み込み
;;   lisp/init-*.el       機能別設定
;;   local.el             マシン固有設定（任意・git 管理外、local.el.example 参照）
;;   custom.el            M-x customize の保存先（git 管理外）

;;; Code:

(when (version< emacs-version "29.1")
  (error "この設定は Emacs 29.1 以降が必要（現在 %s）" emacs-version))

;;; パッケージ管理 ---------------------------------------------------------

(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/"))
      package-archive-priorities
      '(("gnu" . 30) ("nongnu" . 20) ("melpa" . 10)))
(package-initialize)

(require 'use-package)
(setq use-package-always-ensure nil     ; 外部パッケージは個別に :ensure t
      use-package-expand-minimally t)
;; 未導入パッケージは :ensure t により初回起動時に自動インストールされる

;;; 設定ファイル -----------------------------------------------------------

(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file 'noerror 'nomessage)

(add-to-list 'load-path (locate-user-emacs-file "lisp"))

(require 'init-core)        ; 言語・文字コード・基本動作
(require 'init-ui)          ; フレーム・テーマ・フォント・モードライン
(require 'init-keys)        ; グローバルキーバインド
(require 'init-completion)  ; ミニバッファ補完・検索（旧 anything / color-moccur）
(require 'init-ime)         ; 日本語入力（旧 ibus-mozc）
(require 'init-prog)        ; flymake / eglot / タグ / C・C++
(require 'init-tex)         ; YaTeX
(require 'init-ruby)        ; Ruby
(require 'init-claude)      ; Claude Code（claude-code-ide.el）

;; マシン固有設定（旧 99-machine.el）
(load (locate-user-emacs-file "local.el") 'noerror 'nomessage)

;;; init.el ends here
