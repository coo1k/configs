(setq gc-cons-threshold 100000000)
(setq read-process-output-max (* 1024 1024))
(setq inhibit-startup-screen t)

;; 1. Setup Straight.el
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name "straight/repos/straight.el/bootstrap.el" user-emacs-directory))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

;; 2. Make use-package use straight by default
(straight-use-package 'use-package)
(setq straight-use-package-by-default t)

;; 3. Package Configurations
(use-package s)
(use-package json)
(use-package cl-lib)
(use-package request)
(use-package hmac)
(use-package xmlgen)
(use-package mimetypes)
(use-package dash)
(use-package js-comint)
(use-package auto-highlight-symbol 
  :config (global-auto-highlight-symbol-mode 1))
;;(use-package outline-magic)
(use-package hydra)
(use-package annotate)
(use-package all-the-icons)
(use-package magit)
(use-package expand-region :bind ("C-=" . er/expand-region))
(use-package move-text :bind (("M-<up>" . move-text-up) ("M-<down>" . move-text-down)))
(use-package company :config (global-company-mode 1))
(use-package nix-mode)

(use-package aidermacs
  :straight (aidermacs :type git :host github :repo "MatthewZMD/aidermacs")
  :bind (("C-c a" . aidermacs-transient-menu))
  :custom
  (aidermacs-default-chat-mode 'architect)
  (aidermacs-default-model "ollama_chat/qwen2.5-coder:7b"))

(use-package yasnippet :config (yas-global-mode 1))

(use-package vertico
  :init
  (setq read-file-name-completion-ignore-case t
        read-buffer-completion-ignore-case t
        completion-ignore-case t)
  :config (vertico-mode 1))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))

(use-package hotfuzz
  :straight t
  :demand t
  :config
  (add-to-list 'completion-styles 'hotfuzz t)
  ;; No 'require' or 'hotfuzz-vertico-mode' needed. 
  ;; Hotfuzz works automatically as a completion-style once added.
  (setq completion-ignore-case t))

(use-package marginalia :config (marginalia-mode 1))

(use-package embark
  :bind (("C-." . embark-act) ("C-;" . embark-dwim))
  :config
  (add-hook 'eldoc-documentation-functions #'embark-eldoc-first-target))

(use-package embark-consult :after (embark consult))
(use-package org-bullets :hook (org-mode . org-bullets-mode))
(use-package markdown-mode :mode ("README\\.md\\'" . gfm-mode))

(use-package eglot
  :hook ((js-ts-mode python-ts-mode) . eglot-ensure))

(use-package gruvbox-theme
  :straight t
  :config
  (load-theme 'gruvbox-dark-hard t))

(use-package treesit-auto
  :custom
  ;; 'prompt (default) asks before installing a missing grammar
  ;; t automatically installs without prompting
  (treesit-auto-install t) 
  :config
  ;; Add all available tree-sitter modes to auto-mode-alist
  (treesit-auto-add-to-auto-mode-alist 'all) 
  ;; Enable global auto-mode
  (global-treesit-auto-mode))

(add-to-list 'auto-mode-alist '("\\.y[a]?ml\\'" . yaml-ts-mode))
;; Set Iosevka Light globally
(set-face-attribute 'default nil 
                    :family "Iosevka" 
                    :height 160   ; Emacs height is 1/10pt (160 = 16pt)
                    :weight 'light)

;; Ensure all future frames use this font
(add-to-list 'default-frame-alist '(font . "Iosevka-16:weight=light"))

;; 4. Global UI & Keys
(recentf-mode 1)
(show-paren-mode 1)
(global-display-line-numbers-mode 1)
(menu-bar-mode 0)
(tool-bar-mode 0)

(global-set-key (kbd "C-<tab>") 'other-window)
(global-set-key (kbd "C-x p f") 'project-find-file)

(setq major-mode-remap-alist
      '((yaml-mode . yaml-ts-mode) (js2-mode . js-ts-mode) (python-mode . python-ts-mode)))

(add-to-list 'default-frame-alist '(fullscreen . maximized))
(with-eval-after-load 'org
  (add-hook 'org-tab-first-arg-hook 'org-table-next-field))

(custom-set-variables
 '(custom-safe-themes '("a5270d86fac30303c5910be7403467662d7601b821af2ff0c4eb181153ebfc0a" default)))
