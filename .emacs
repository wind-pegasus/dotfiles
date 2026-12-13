;; -*- lexical-binding: t; -*-
(setq custom-file "~/.emacs.custom.el")
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; General UI stuff
(menu-bar-mode 0)
(tool-bar-mode 0)
(scroll-bar-mode 0)
(ido-mode 1) ;;auto-complete stuff
(ido-everywhere 1) ;;auto-complete stuff
(global-display-line-numbers-mode) ;; Line Number
(setq display-line-numbers-type 'relative) ;; Dynamic Line Number
(custom-set-variables  '(inhibit-startup-screen t)) ;; splash screen remove
(set-frame-font "Inconsolata 15" nil t) ;; font

(defvar my/themes '(gruber-darker solarized-light solarized-gruvbox-dark)
  "List of themes to cycle through.")

;; Function for Themes Setting
(defun my/cycle-themes ()
  "Disable active themes and load the next theme in `my/themes'."
  (interactive)
  (let* ((current (car custom-enabled-themes))
         (next (or (cadr (member current my/themes))
                   (car my/themes))))
    (mapc #'disable-theme custom-enabled-themes)
    (load-theme next t)
    (message "Loaded theme: %s" next)))

;; Load the first theme on startup
(load-theme (car my/themes) t)
;; Bind to F5
(global-set-key (kbd "<f5>") #'my/cycle-themes)

;; Smex Setup
(require 'smex)
(smex-initialize)
(global-set-key (kbd "M-x") 'smex)
;; Keep access to the standard M-x
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)

;; Setup Iedit
(use-package iedit
  :ensure t
  :bind ("C-;" . iedit-mode))

;; Multiple Cursors
(use-package multiple-cursors
  :ensure t)

(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->")         'mc/mark-next-like-this)
(global-set-key (kbd "C-<")         'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<")     'mc/mark-all-like-this)
(global-set-key (kbd "C-\"")        'mc/skip-to-next-like-this)
(global-set-key (kbd "C-:")         'mc/skip-to-previous-like-this)

;;Epub Reader
(use-package nov
  :ensure t)

;; Duplicate a line/text
(global-set-key (kbd "M-d") 'duplicate-dwim)

;; move-text keybinding & function to indent line
(move-text-default-bindings)

(defun indent-region-advice (&rest ignored)
  (let ((deactivate deactivate-mark))
    (if (region-active-p)
        (indent-region (region-beginning) (region-end))
      (indent-region (line-beginning-position) (line-end-position)))
    (setq deactivate-mark deactivate)))

(advice-add 'move-text-up :after 'indent-region-advice)
(advice-add 'move-text-down :after 'indent-region-advice)

;; Auto completion
(use-package company
  :ensure t
  :hook (after-init . global-company-mode)
  :custom
  (company-minimum-prefix-length 1)      ; Trigger popup after 1 character
  (company-idle-delay 0.1)               ; Short delay before showing completions
  (company-tooltip-align-annotations t))

;; Set-up for Maven
(use-package mvn
  :ensure t)

(use-package bash-completion
  :ensure t
  :config
  (bash-completion-setup))

;;; Whitespace mode
(defun rc/set-up-whitespace-handling ()
  (interactive)
  (whitespace-mode 1)
  (add-to-list 'write-file-functions 'delete-trailing-whitespace))

(add-hook 'tuareg-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'c++-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'c-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'simpc-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'emacs-lisp-mode 'rc/set-up-whitespace-handling)
(add-hook 'java-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'lua-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'rust-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'scala-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'markdown-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'haskell-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'python-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'erlang-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'asm-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'fasm-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'go-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'nim-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'yaml-mode-hook 'rc/set-up-whitespace-handling)
(add-hook 'porth-mode-hook 'rc/set-up-whitespace-handling)

(global-set-key(kbd "C-x W") 'whitespace-mode)
;; eglot setups for LSPs
(use-package eglot
  :ensure nil
  :hook ((java-mode . eglot-ensure)
         (java-ts-mode . eglot-ensure)
	 (markdown-mode . eglot-ensure)
	 (markdown-ts-appear . eglot-ensure)
	 (c-mode . eglot-ensure)
	 (c++-mode . eglot-ensure)
	 (c-ts-mode . eglot-ensure)
	 (c++-ts-mode . eglot-ensure)))
(put 'upcase-region 'disabled nil)
