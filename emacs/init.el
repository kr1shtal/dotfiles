;; Performance tweaks
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6
      read-process-output-max (* 1024 1024))

;; MELPA
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)

;; Appereance
(menu-bar-mode 0)
(tool-bar-mode 0)
(scroll-bar-mode 0)
(blink-cursor-mode 0)

;; Line numbers
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)
(hl-line-mode 1)
(column-number-mode 1)

;; Brackets
(show-paren-mode 1)
(electric-pair-mode 1)
(delete-selection-mode)

(save-place-mode 1)
(recentf-mode 1)
(setq recentf-max-saved-items 50)

;; ESC for quit
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)

;; Font
(set-face-attribute 'default nil :font "Consolas" :height 160 :weight 'medium)

;; Theme
(load-theme 'naysayer t)

;; Encoding
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(set-selection-coding-system 'utf-8)

;; Indentation
(setq-default tab-width 4
	      indent-tabs-mode nil)

;; No ringbell, no startup message
(setq ring-bell-function 'ignore
      inhibit-startup-message t
      initial-scratch-message nil
      use-file-dialog nil
      use-short-answers t
      default-directory "C:/Dev/"
      frame-title-format "%b")

;; No backups
(setq make-backup-files nil
      auto-save-default nil
      create-lockfiles nil)

;; Vim bindings
(use-package evil
  :ensure t
  :init
  (setq evil-want-integration t
	evil-want-keybinding nil
	evil-vsplit-window-right t
	evil-split-window-below t
	evil-undo-system 'undo-redo)

  :config
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :ensure t
  :config
  (evil-collection-init))

(use-package evil-escape
  :ensure t
  :init
  (setq-default evil-escape-key-sequence "kj"
		evil-escape-delay 0.2)
  :config
  (evil-escape-mode 1))

(use-package corfu
  :ensure t
  :demand t
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.1)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  :config
  (global-corfu-mode 1))

(use-package eglot
  :ensure nil
  :hook ((python-mode . eglot-ensure))
  :config
  (setq eglot-events-buffer-size 0
        eglot-sync-connect nil)
  (add-to-list 'eglot-server-programs
               '((python-mode python-ts-mode) . ("jedi-language-server"))))

(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 16 1024 1024)
                  gc-cons-percentage 0.1)))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
