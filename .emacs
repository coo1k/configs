(setq package-enable-at-startup nil)
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

(package-initialize)
(require 'package)
(eval-when-compile
  (require 'use-package))
(add-to-list 'package-archives '("gnu" . "https://elpa.gnu.org/packages/"))
(add-to-list 'package-archives '("nongnu" . "https://elpa.nongnu.org/nongnu/"))
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(add-to-list 'package-load-list "~/.emacs.d/my-tabby/")

(use-package s :ensure t)
(use-package json :ensure t)
(use-package cl-lib :ensure t)
(use-package request :ensure t)
(use-package hmac :ensure t)
(use-package xmlgen :ensure t)
(use-package mimetypes :ensure t)
(use-package dash :ensure t)
(use-package js-comint :ensure t)
;;(use-package nodejs-repl :ensure t)
(use-package auto-highlight-symbol :ensure t)
(use-package outline-magic :ensure t)
(use-package yasnippet :ensure t)
(use-package auto-complete :ensure t)
(use-package hydra :ensure t)
(straight-use-package 'aidermacs)
(use-package aidermacs
  :bind (("C-c a" . aidermacs-transient-menu))
  :config
  ; Set API_KEY in .bashrc, that will automatically picked up by aider or in elisp
  ; defun my-get-openrouter-api-key yourself elsewhere for security reasons
  :custom
  ; See the Configuration section below
  (aidermacs-default-chat-mode 'architect)
  (aidermacs-default-model "ollama_chat/qwen2.5-coder:7b"))
;;(use-package rustic :ensure t)
(use-package org
  :config
  (setq org-ellipsis " ▼"
	org-hide-emphasis-markers t))
(use-package org-bullets
  :after org
  :hook (org-mode . org-bullets-mode))
(use-package org-mime :ensure)

(setq package-load-list '((tabby-mode nil) (all t)))
;;(setq tabby-api-url "http://localhost:8080")
;;(require 'tabby-mode)

(advice-add #'project-find-regexp :override #'consult-ripgrep)
;; (use-package projectile
;;   :ensure t
;;   :init
;;   (projectile-mode +1)
;;   :bind (:map projectile-mode-map
;;               ("M-p" . projectile-command-map)))
;; (setq projectile-project-search-path '("~/Projects/"))
;;(setq twitch-api-username "kunawl")
;;(setq twitch-api-oauth-token "spq1t2j9631aojmll0fm0ng3hc5jqq")
;;(setq rcirc-server-alist '("irc://irc.chat.twitch.tv:6697"))

;; (global-set-key (kbd "C-c I") 'irc)
;; (setq rcirc-server-alist
;;       '(("irc.chat.twitch.tv" ; Hostname
;;        :port 6697          ; Standard port for secure IRC
;;        :nick "kunawl"       ; Your nickname
;;        :encryption tls     ; Specify to use encryption
;;        :channels ("#kunawl"))))

;; (setq rcirc-authinfo
;;        '(("irc.chat.twitch.tv" nickserv "kunawl" "oauth:ag4uol09oru7hyjgcrtus8wc0vjs00l10vbcujdnfravq608tghiq2k06dg")))

;; (use-package js2-mode
;;   :ensure t
;;   :init
;;   (which-function-mode t)
;;   (setq-default indent-tabs-mode nil)
;;   :hook (js2-mode . lsp-deferred)
;;   :commands lsp)

(add-hook 'after-init-hook 'global-company-mode)
;;(global-auto-highlight-symbol-mode t)
;; Enable rich annotations using the Marginalia package
(use-package marginalia
  :ensure t
  ;; Bind `marginalia-cycle' locally in the minibuffer.  To make the binding
  ;; available in the *Completions* buffer, add it to the
  ;; `completion-list-mode-map'.
  :bind (:map minibuffer-local-map
         ("M-A" . marginalia-cycle))
  :init
  (marginalia-mode))

(use-package exec-path-from-shell :ensure t)
(use-package hydra :ensure t)
;; WEB MODE
;;(use-package web-mode  :ensure t)

;; ASTRO
;; (define-derived-mode astro-mode web-mode "astro")
;; (setq auto-mode-alist
;;       (append '((".*\\.astro\\'" . astro-mode))
;;               auto-mode-alist))

;; EGLOT
(use-package eglot
  :ensure t)

(add-hook 'js-ts-mode 'eglot-ensure)

(when (memq window-system '(mac ns x))
  (exec-path-from-shell-initialize))

(add-hook 'outline-minor-mode-hook 
          (lambda () 
            (define-key outline-minor-mode-map  (kbd "<f12>") 'outline-cycle)))
(add-to-list 'exec-path "~/.local/bin")
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '((python-mode python-ts-mode) . ("basedpyright-langserver" "--stdio"))))
(add-hook 'python-ts-mode-hook 'eglot-ensure)

(setq mode-line-modes
      (mapcar (lambda (elem)
                (pcase elem
                  (`(:propertize (,_ minor-mode-alist . ,_) . ,_)
                   "")
                  (t elem)))
              mode-line-modes))

(setq treesit-language-source-alist
   '((bash "https://github.com/tree-sitter/tree-sitter-bash")
     (cmake "https://github.com/uyha/tree-sitter-cmake")
     (css "https://github.com/tree-sitter/tree-sitter-css")
     (elisp "https://github.com/Wilfred/tree-sitter-elisp")
     (go "https://github.com/tree-sitter/tree-sitter-go")
     (html "https://github.com/tree-sitter/tree-sitter-html")
     (javascript "https://github.com/tree-sitter/tree-sitter-javascript" "master" "src")
     (json "https://github.com/tree-sitter/tree-sitter-json")
     (make "https://github.com/alemuller/tree-sitter-make")
     (markdown "https://github.com/ikatyang/tree-sitter-markdown")
     (python "https://github.com/tree-sitter/tree-sitter-python")
     (rust "https://github.com/tree-sitter/tree-sitter-rust")
     (toml "https://github.com/tree-sitter/tree-sitter-toml")
     (tsx "https://github.com/tree-sitter/tree-sitter-typescript" "master" "tsx/src")
     (typescript "https://github.com/tree-sitter/tree-sitter-typescript" "master" "typescript/src")
     (vue "https://github.com/ikatyang/tree-sitter-vue")
     (yaml "https://github.com/ikatyang/tree-sitter-yaml")))

(setq major-mode-remap-alist
 '((yaml-mode . yaml-ts-mode)
   (bash-mode . bash-ts-mode)
   (js2-mode . js-ts-mode)
   (typescript-mode . typescript-ts-mode)
   (json-mode . json-ts-mode)
   (css-mode . css-ts-mode)
   (python-mode . python-ts-mode)))

(add-to-list 'load-path (concat user-emacs-directory "axe/" ))
(load "axe")
(load "axe-util")
(load "axe-buffer-mode")
(load "axe-api")
(load "axe-s3")
(load "axe-lambda")
(load "axe-logs")

;;(add-to-list 'load-path (concat user-emacs-directory "yaml-mode/"))
;;(use-package 'yaml-mode :ensure t)
(add-to-list 'auto-mode-alist '("\\.yml\\'" . yaml-ts-mode))
(add-to-list 'auto-mode-alist '("\\.mjs\\'" . js-ts-mode))
(add-to-list 'auto-mode-alist '("\\.js\\'" . js-js-mode))
(add-to-list 'auto-mode-alist '("\\.ts\\'" . js-ts-mode))
(add-to-list 'auto-mode-alist '("\\.tsx\\'" . js-ts-mode))
;;(add-to-list 'auto-mode-alist '("\\.rs\\'" . rustic-mode))
(add-to-list 'auto-mode-alist '("\\.vue\\'" . vue-ts-mode))

;; (use-package savehist
;;   :ensure t
;;   :init
;;   (savehist-mode))
;; LSP Settings
;; (use-package lsp-ui)
;; (use-package lsp-mode
;;   :commands (lsp lsp-deferred)
;;   :init
;;   ;; set prefix for lsp-command-keymap (few alternatives - "C-l", "C-c l")
;;   (setq lsp-keymap-prefix "C-c l")
;;   (setq +format-with-lsp nil)
;;   (setq lsp-headerline-breadcrumb-icons-enable t)
;;   :config
;;   (lsp-enable-which-key-integration t))

;;(use-package lsp-treemacs :after lsp)
;; if you are helm user
;;(use-package helm-lsp :commands helm-lsp-workspace-symbol)
;; if you are ivy user
;;(use-package lsp-ivy :commands lsp-ivy-workspace-symbol)
;;(use-package lsp-treemacs :commands lsp-treemacs-errors-list)

;; optionally if you want to use debugger
;;(use-package dap-mode)
;; (use-package dap-LANGUAGE) to load the dap adapter for your language

;; optional if you want which-key integration
;;(use-package which-key    :config    (which-key-mode))


;; End LSP settings

(setq gc-cons-threshold 100000000)
(setq read-process-output-max (* 1024 1024)) ;; 1mb

;;(add-to-list 'load-path "/opt/local/share/emacs/site-lisp/mu4e")
;;(set-face-font 'default "Inconsolata-16")
(set-face-font 'default "Iosevka Light-16")
(add-to-list 'default-frame-alist '(font . "Iosevka Light-16"))
(set-frame-font "Iosevka Light-16")
(use-package magit :ensure t)
(use-package hotfuzz
  :ensure t
  :init
  (setq completion-ignore-case t)
  (setq completions-common-part t)
  (setq completion-styles '(hotfuzz))
  (hotfuzz-vertico-mode t))
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion)))))
(use-package vertico
  :ensure t
  :init
  (setq read-file-name-completion-ignore-case t
      read-buffer-completion-ignore-case t
      completion-ignore-case t)
  (vertico-mode))
;;(use-package perspective
;;  :custom
;;  (persp-mode-prefix-key (kbd "C-x x"))
;;  :init
;;  (persp-mode)
;;  :ensure t)
;;(use-package helm :ensure t)
;;(use-package helm-config :ensure t)
(use-package auto-highlight-symbol :ensure t)
(use-package all-the-icons :ensure t)
;;(use-package imenu-anywhere :ensure t)

(use-package embark
  :ensure t

  :bind
  (("C-." . embark-act)         ;; pick some comfortable binding
   ("C-;" . embark-dwim)        ;; good alternative: M-.
   ("C-h B" . embark-bindings)) ;; alternative for `describe-bindings'

  :init

  ;; Optionally replace the key help with a completing-read interface
  (setq prefix-help-command #'embark-prefix-help-command)

  ;; Show the Embark target at point via Eldoc.  You may adjust the Eldoc
  ;; strategy, if you want to see the documentation from multiple providers.
  (add-hook 'eldoc-documentation-functions #'embark-eldoc-first-target)
  (setq eldoc-documentation-strategy #'eldoc-documentation-compose-eagerly)

  :config

  ;; Hide the mode line of the Embark live/completions buffers
  (add-to-list 'display-buffer-alist
               '("\\`\\*Embark Collect \\(Live\\|Completions\\)\\*"
                 nil
                 (window-parameters (mode-line-format . none)))))

;; Consult users will also want the embark-consult package.
(use-package embark-consult
  :ensure t ; only need to install it, embark loads it after consult if found
  :hook
  (embark-collect-mode . consult-preview-at-point-mode))


;;(use-package helm-imenu :ensure t)
(use-package markdown-mode
  :ensure t
  :mode ("README\\.md\\'" . gfm-mode)
  :init (setq markdown-command "multimarkdown"))
(use-package yasnippet :ensure t)
;;(use-package yafolding :ensure t)

(add-to-list 'auto-mode-alist '("\\.js\\'" . js2-mode))
(add-to-list 'auto-mode-alist '("\\.mjs\\'" . js2-mode))
;;(add-hook 'js2-mode-hook 'yas-minor-mode)
(add-hook 'js2-mode-hook 'auto-highlight-symbol)
(add-hook 'js-ts-mode-hook 'eglot-ensure)
;;(add-hook 'js2-mode-hook 'lsp-mode)
;;(define-key helm-map (kbd "<tab>") 'helm-execute-persistent-action)
;;(setq w32-use-visible-system-caret nil)

;;(global-set-key (kbd "C-x b") 'helm-buffers-list)
;;(global-set-key (kbd "C-x r b") 'helm-bookmarks)
;;(global-set-key (kbd "C-x m") 'helm-M-x)
;;(global-set-key (kbd "M-y") 'helm-show-kill-ring)
;;(global-set-key (kbd "C-x C-f") 'helm-find-files)
 
(global-set-key (kbd "C-x x <right>") 'persp-next)
(global-set-key (kbd "C-x x <left>") 'persp-prev)
(global-set-key (kbd "C-<tab>") 'other-window)
(global-set-key (kbd "M-`") 'other-window)
;;(blink-cursor-mode 1)
(global-set-key (kbd "C-=") 'er/expand-region)
(global-set-key (kbd "M-<up>") 'move-text-up)
(global-set-key (kbd "M-<down>") 'move-text-down)
(global-set-key (kbd "S-C-<left>") 'shrink-window-horizontally)
(global-set-key (kbd "S-C-<right>") 'enlarge-window-horizontally)
;;(global-set-key (kbd "S-C-<down>") 'shrink-window)
;;(global-set-key (kbd "S-C-<up>") 'enlarge-window)
;;(global-set-key (kbd "S-C-<tab>") 'persp-next)
;;(global-set-key (kbd "M-<tab>") 'persp-next)
(global-set-key (kbd "<f5>") 'mu4e-in-new-frame)
;;(global-set-key (kbd "C-.") #'imenu-anywhere)
(global-set-key (kbd "C-x p f") 'project-find-file)
(global-set-key (kbd "C-c f b") 'flymake-show-diagnostics-buffer)
;;(global-set-key (kbd "C-.") 'xref-find-definitions)
(global-set-key (kbd "C-,") 'xref-go-back)
(set-cursor-color "blue")

(yas-global-mode 1)
;;(persp-mode 1)
;;(helm-mode 1)
(use-package annotate :ensure t)
(annotate-mode t)
(show-paren-mode t)
(global-display-line-numbers-mode 1)
(menu-bar-mode 0)
(tool-bar-mode 0)
(global-auto-highlight-symbol-mode 1)
(global-auto-complete-mode t)
;;(set-background-color "FloralWhite")
(setq make-backup-files nil)
;;(setq auto-save-file-name-transforms `((".*" "notes")))
;;(setq auto-save-default t      auto-save-timeout 10      auto-save-interval 200)
(setq inhibit-startup-screen t)
(setq helm-ff-file-name-history-use-recentf t)
(recentf-mode 1)
(setq-default recent-save-file "~/.emacs.d/recentf")
(setq recentf-max-menu-items 25)
(setq recentf-max-saved-items 25)
(global-set-key "\C-x\ \C-r" 'recentf-open-files)
;;(setq persp-state-default-file "~/emacs/all.persp")
;;(persp-state-restore "~/emacs/all.persp")
;;(persp-switch "mycroftbot")
(load-theme 'gruvbox-dark-hard t)

;;(add-hook 'window-setup-hook 'toggle-frame-maximized t)
(find-file "~/.emacs")
(when (memq window-system '(mac ns x))
  (exec-path-from-shell-initialize))
;;(add-to-list 'default-frame-alist '(fullscreen . fullboth)) 
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("a5270d86fac30303c5910be7403467662d7601b821af2ff0c4eb181153ebfc0a"
     "ba323a013c25b355eb9a0550541573d535831c557674c8d59b9ac6aa720c21d3"
     "871b064b53235facde040f6bdfa28d03d9f4b966d8ce28fb1725313731a2bcc8"
     "046a2b81d13afddae309930ef85d458c4f5d278a69448e5a5261a5c78598e012"
     "d445c7b530713eac282ecdeea07a8fa59692c83045bf84dd112dd738c7bcad1d"
     default))
 '(grep-find-ignored-directories
   '("SCCS" "RCS" "CVS" "MCVS" ".src" ".svn" ".git" ".hg" ".bzr" "_MTN"
     "_darcs" "{arch}" "node_modules"))
 '(ispell-dictionary nil)
 '(package-selected-packages
   '(aider aidermacs annotate auto-complete auto-highlight-symbol
	   chatgpt-shell company eglot ellama embark-consult
	   exec-path-from-shell expand-region fireplace flymake-jshint
	   gruvbox-theme helm-twitch hmac hotfuzz imenu-anywhere
	   js-comint js2-mode lsp-treemacs lsp-ui magit marginalia
	   mimetypes multiple-cursors nodejs-repl orderless
	   org-bullets org-mime outline-magic perspective request
	   rustic standard-themes tabby-mode treemacs-all-the-icons
	   use-package vertico vue-mode web-mode which-key xmlgen
	   yasnippet)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
