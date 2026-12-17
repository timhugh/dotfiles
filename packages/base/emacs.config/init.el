;; -*- lexical-binding: t; -*-
(setq inhibit-startup-message t)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org") t)
(package-initialize)
(require 'use-package)
(setq use-package-always-ensure t)

(use-package emacs
  :init
  (tool-bar-mode -1)
  (recentf-mode 1)
  (savehist-mode 1)
  (save-place-mode 1)
  (global-auto-revert-mode 1)
  (which-key-mode 1)
  (global-display-line-numbers-mode 1)
  (delete-selection-mode 1)
  (setq ring-bell-function 'ignore
	use-short-answers t))

(use-package vertico :init (vertico-mode))
(use-package marginalia :init (marginalia-mode))
(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))
(use-package consult)

(use-package corfu
  :custom (corfu-auto t)
  :init (global-corfu-mode))

(use-package magit)

(use-package eglot
  :ensure nil
  :hook ((c-mode c++-mode c-ts-mode c++-ts-mode) . eglot-ensure)
  :config
  (add-to-list 'eglot-server-programs
	       '((c-mode c++-mode c-ts-mode c++-ts-mode)
		 . ("clangd"))))

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)
