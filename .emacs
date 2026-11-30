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
(load-theme 'gruber-darker t) ;; Theme
(custom-set-variables  '(inhibit-startup-screen t)) ;; splash screen remove
(set-frame-font "Inconsolata 15" nil t) ;; font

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

;; Auto-comlpetion for Emacs Suitable Haprland
;;(use-package corfub
;;  :custom
 ;; (corfu-auto t)       
  ;;(corfu-cycle t)      
 ;; :init
 ;; (global-corfu-mode))

;; Set-up for Maven
(use-package mvn
  :ensure t)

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
