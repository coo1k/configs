(setq gc-cons-threshold 100000000)
(setq read-process-output-max (* 1024 1024))
(setq inhibit-startup-screen t)

;; Startup uses a large GC threshold for speed; restore a saner value
;; once init has finished so runtime GC pauses don't grow unbounded.
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold (* 32 1024 1024))))

;; 1. Setup Straight.el
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name "straight/repos/straight.el/bootstrap.el" user-emacs-directory))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

;; 2. Make use-package use straight by default
(add-to-list 'straight-built-in-pseudo-packages 'project)
(add-to-list 'straight-built-in-pseudo-packages 'xref)
(add-to-list 'straight-built-in-pseudo-packages 'eglot)
(add-to-list 'straight-built-in-pseudo-packages 'json)
(add-to-list 'straight-built-in-pseudo-packages 'cl-lib)
(straight-use-package 'use-package)
(setq straight-use-package-by-default t)

;; 3. Package Configurations
(use-package s :defer t)
(use-package json)
(use-package cl-lib)
(use-package request :defer t)
(use-package hmac :defer t)
(use-package xmlgen :defer t)
(use-package mimetypes :defer t)
(use-package dash :defer t)
(use-package js-comint :defer t)
(use-package auto-highlight-symbol
  :config (global-auto-highlight-symbol-mode 1))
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

(use-package marginalia :config (marginalia-mode 1))
(savehist-mode 1)

(use-package embark
  :bind (("C-." . embark-act) ("C-;" . embark-dwim))
  :config
  (add-hook 'eldoc-documentation-functions #'embark-eldoc-first-target))

(use-package consult
  :bind (("C-x b" . consult-buffer)
         ("M-y" . consult-yank-pop)
         ("M-g g" . consult-goto-line)
         ("M-s l" . consult-line)
         ("M-s r" . consult-ripgrep)))
(use-package embark-consult :after (embark consult))
(use-package org-bullets :hook (org-mode . org-bullets-mode))
(use-package markdown-mode :mode ("README\\.md\\'" . gfm-mode))

(use-package eglot
  :hook ((js-mode python-mode js-ts-mode python-ts-mode) . eglot-ensure))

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
(add-to-list 'auto-mode-alist '("\\.mjs\\'" . js-ts-mode))

;; Set Iosevka Light globally
(set-face-attribute 'default nil 
                    :family "Iosevka" 
                    :height 160   ; Emacs height is 1/10pt (160 = 16pt)
                    :weight 'light)

(use-package exec-path-from-shell
  :config (exec-path-from-shell-initialize))

;; 4. Global UI & Keys
(recentf-mode 1)
(show-paren-mode 1)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(menu-bar-mode 0)
(tool-bar-mode 0)

(global-set-key (kbd "C-<tab>") 'other-window)
(global-set-key (kbd "C-x p f") 'project-find-file)

(add-to-list 'default-frame-alist '(fullscreen . maximized))
(with-eval-after-load 'org
  (add-hook 'org-tab-first-arg-hook 'org-table-next-field))

;; vue-ts-mode (previously in ~/.emacs.d/init.el, which never loads:
;; Emacs reads only one of ~/.emacs.el, ~/.emacs, ~/.emacs.d/init.el,
;; in that order, and ~/.emacs wins here)
(add-to-list 'load-path (concat user-emacs-directory "vue-ts-mode"))
(require 'vue-ts-mode)

;; Twitch chat client (EventSub/Helix, not the legacy IRC gateway)
(use-package websocket)
(add-to-list 'load-path (concat user-emacs-directory "site-lisp"))
(require 'twitch-chat)
;; Register an app at https://dev.twitch.tv/console/apps ("Client Type":
;; Public, OAuth Redirect URL can be anything e.g. http://localhost — it's
;; unused by the device-code flow) and put its Client ID here:
(setq twitch-chat-client-id "k1h62i8mncwec3s9pp3iux7btmvxev")

;; Customize-generated settings live in their own file so `M-x customize`
;; doesn't rewrite this one.
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)

;; emacsclient frames show up unfocused under Muffin/Mutter's
;; focus-stealing prevention (the new frame comes from the background
;; `emacs --daemon` process, which the WM doesn't treat as
;; user-initiated). Force focus onto every new client frame.
(add-hook 'server-after-make-frame-hook
          (lambda ()
            (select-frame-set-input-focus (selected-frame))))
