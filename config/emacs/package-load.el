;; -*- lexical-binding: t; -*-

;;                                 THE PACKAGE                                ;;
;; ========================================================================== ;;

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(package-initialize)

(unless (package-installed-p 'use-package)
  (package-install 'use-package)
  )

(use-package f
	     :ensure t
	   )

(defun on-ibuffer-mode ()
  (ibuffer-switch-to-saved-filter-groups "main-config")
  )

(use-package ibuffer
  :hook (ibuffer-mode . on-ibuffer-mode)
  )


;; ========================================================================== ;;
;;                                 Keybindings                                ;;
;; ========================================================================== ;;

(use-package which-key
  :ensure t
  :config (which-key-mode 1)
  )

(use-package general
:ensure t)

(use-package hydra
:ensure t)

(use-package evil
	:ensure t
    :custom
    (evil-want-integration t)
    (evil-want-keybinding nil)
	:config
	(evil-mode 1)
    (evil-define-key 'normal 'global (kbd "C-r") 'query-replace)
    (evil-define-key 'normal 'global (kbd "C-M-r") 'query-replace-regexp)
)

(use-package evil-collection
  :after evil
  :ensure t
  :config
  (evil-collection-init)
  )

;; ========================================================================== ;;
;;                             Programming related                            ;;
;; ========================================================================== ;;

;; (defun launch-lsp ()
;;   (lsp)
;;   ; (corfu-mode 1)
;;   (yas-minor-mode 1)
;;   ;; (tree-sitter-hl-mode)
;;   ; (lsp-semantic-tokens-mode 1)
;;   (company-mode -1)
;;   )


;; (use-package lsp-mode
;;   :init (setq lsp-keymap-prefix "C-[")
;;   (setq lsp-clients-clangd-args (list "--header-insertion-decorators=0" "--clang-tidy" "--enable-config" "--log=verbose"))
;;   ;(setq lsp-clients-clangd-executable t)
;;   (setq lsp-clangd-binary-path "/usr/lib/llvm/18/bin/clangd")
;;   :commands lsp
;;   :config
;;   (setq lsp-eldoc-render-all t)
;;   (setq lsp-lens-enable nil)
;;   (lsp-enable-which-key-integration t)
;;   (setq lsp-completion-provider :none)
;;   (setq lsp-semantic-tokens-enable t)
;;   (setq lsp-semantic-tokens-warn-on-missing-face t)
;;   (setq lsp-completion-default-behaviour :insert)
;;   ;; :hook ((c-mode css-mode web-mode java-mode js2-mode mhtml-mode rust-mode python-mode LaTeX-mode) . launch-lsp)
;;   :ensure t)

(defun launch-eglot ()
  "Start Eglot along with other useful minor modes."
  (eglot-ensure)
  (company-mode 1)
  ; (corfu-mode 1)
  (yas-minor-mode 1)
  ;(tree-sitter-hl-mode)
  ;(eglot-semtok-font-lock-init)
  )

(use-package eglot
  :ensure t
  ;; :init
  ;; (require 'eglot-semtok "/home/mrghastien/os-files/.config/emacs/manual/eglot-supplements/eglot-semtok.el")
  :config
  (evil-define-key 'normal eglot-mode-map
    (kbd "SPC f") 'eglot-format
    (kbd "SPC r") 'eglot-rename
    (kbd "SPC a") 'eglot-code-actions
    )
  (evil-define-key 'normal flymake-mode-map
    (kbd "SPC n") 'flymake-goto-next-error
    (kbd "SPC p") 'flymake-goto-prev-error
    )
  :custom
  (eglot-report-progress nil)


  :config
  (add-to-list 'eglot-server-programs
               '(c-ts-mode . ("clangd" "--query-driver=/home/bmorino/zephyr-sdk-1.0.1/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-*"))
               )
  :hook ((c-mode c++-mode c-ts-mode css-mode csharp-ts-mode web-mode java-mode java-ts-mode js2-mode mhtml-mode rust-mode python-mode LaTeX-mode typst-ts-mode python-ts-mode qml-ts-mode) . launch-eglot)
  ;; (eglot-connect . 'eglot-semtok-on-connected)
  )

(use-package treesit
  :config
  (setq treesit-font-lock-level 4)
  (setf
   (alist-get "\\.c\\'" auto-mode-alist) 'c-ts-mode
   (alist-get "\\.h\\'" auto-mode-alist) 'c-ts-mode
   (alist-get "\\.java\\'" auto-mode-alist) 'java-ts-mode
   (alist-get "\\.lua\\'" auto-mode-alist) 'lua-ts-mode
   )
  )

(use-package company
  :ensure t
  :bind (
         ("C-SPC" . company-complete)
          :map company-active-map
         ("M-j" . company-select-next)
         ("M-k" . company-select-previous)
         ;; ("<escape>" . company-abort)
         )
  :config
  (setq company-idle-delay (lambda () (if (company-in-string-or-comment) nil 0)))
  (setq company-minimum-prefix-length 1)
  (setq company-global-modes nil)
  (global-company-mode 1)
  :custom
  (company-tooltip-align-annotations t)
  (company-tooltip-margin 2)
  (company-echo-delay 0.1)
  (company-tooltip-flip-when-above t)
  (company-tooltip-width-grow-only t)
  (company-tooltip-maximum-width 80)
  )

(use-package autoinsert
  :config
  (setq auto-insert-query nil)
  (auto-insert-mode 1)
  (add-to-list 'auto-insert-alist '(("\\.\\([Hh]\\|hh\\|hpp\\|hxx\\|h\\+\\+\\)\\'" . "C / C++ header")
  (replace-regexp-in-string "[^A-Z0-9]" "_"
                            (string-replace "+" "P"
                                            (upcase
                                             (file-name-nondirectory buffer-file-name))))
  "#ifndef " str n "#define " str "

" _ "

#endif /* ! " str " */"))
  )

(use-package ligature
  :defer t
  :config
  (ligature-set-ligatures '(c-mode c++-mode java-mode python-mode ada-mode) '("->" "<-" "<=" ">=" "==" "!="))
  )

(use-package indent-bars
  :ensure t
  :custom
  (indent-bars-color '(highlight :face-bg nil :blend 0.325))
  (indent-bars-starting-column 0)
  (indent-bars-pattern ". . ")
  (indent-bars-width-frac 0.25)
  (indent-bars-pad-frac 0.1)
  (indent-bars-zigzag nil)
  (indent-bars-display-on-blank-lines t)
  (indent-bars-prefer-character t)
  :hook ((c-mode c-ts-mode c++-mode c++-ts-mode java-mode python-mode vhdl-mode) . indent-bars-mode)
  )

;; ========================================================================== ;;
;;                                File managers                               ;;
;; ========================================================================== ;;

(use-package dired
  :ensure nil
  :commands (dired dired-jump)
  :custom ((dired-listing-switches "-agho --group-directories-first"))
  )

;; ========================================================================== ;;
;;                             Navigation & Search                            ;;
;; ========================================================================== ;;

(use-package ivy
  :ensure t
  :bind (:map ivy-minibuffer-map
              ("C-j" . ivy-next-line)
              ("C-k" . ivy-previous-line)
              )
  :config (ivy-mode 1)
 )


(use-package ivy-rich
  :ensure t
  :config (ivy-rich-mode 1)
  )

(use-package counsel
  :bind (
         ("M-x" . counsel-M-x)
         ("C-x C-f"  . counsel-find-file)
         )
  :ensure t)

;; ========================================================================== ;;
;;                               Org Mode & co.                               ;;
;; ========================================================================== ;;

(defun on-org-mode ()
  ;(text-scale-increase 1)

  ;; (org-indent-mode 1)
  (variable-pitch-mode 1)
  (visual-line-mode 1)

  (setq-local line-spacing 0.25)
  )


(use-package org
  :ensure t
  :hook (org-mode . on-org-mode)
  :config
  (setq org-log-done 'time)
  (setq org-todo-keyword-faces
        '(("BUG" . mg/org-bug)
          ("CRASH" . mg/org-crash)
          )
        )
  (plist-put org-format-latex-options :scale 1.0)
  (add-to-list 'org-latex-packages-alist '("" "tikz" t))
  (setq org-preview-latex-default-process 'imagemagick)
  (setq org-agenda-files '("~/agenda/"))
  (setq org-agenda-block-separator 8411
        org-priority-faces
        '((?A :foreground "#ff4934" :weight bold)
          (?B :foreground "#fe8019" :weight bold)
          (?C :foreground "#b8bb26" :weight bold)
          )
        )
  (setq org-latex-pdf-process '("latexmk -f -pdf -%latex -interaction=nonstopmode -output-directory=%o %f"))

  :custom
  (org-list-allow-alphabetical t)
)
  

(defun org-mode-visual-fill ()
  (setq visual-fill-column-width 120
        visual-fill-column-center-text t)
  (visual-fill-column-mode 1)
  )

(use-package visual-fill-column
  :ensure t
  :hook (org-mode . org-mode-visual-fill))

(use-package org-modern
  :ensure t
  :hook (org-mode . org-modern-mode)
  :hook (org-agenda-finalize . org-modern-agenda)
  :config
  (dolist (face '(window-divider
                  window-divider-first-pixel
                  window-divider-last-pixel))
    (face-spec-reset-face face)
    (set-face-foreground face (face-attribute 'default :background)))
  (set-face-background 'fringe (face-attribute 'default :background))

  (setq
   ;; Edit settings
   org-auto-align-tags nil
   org-tags-column 0
   org-fold-catch-invisible-edits 'show-and-error
   org-special-ctrl-a/e t
   org-insert-heading-respect-content t

   ;; Org styling, hide markup etc.
   org-hide-emphasis-markers t
   org-pretty-entities t
   org-agenda-tags-column 0
   org-ellipsis " ⤵")
  )

(use-package org-roam
  :ensure t
  :custom
  (org-roam-directory "c:/Users/BastienMORINO/Documents/notes")
  (org-roam-capture-templates
   '(("d" "default" plain
      "%?"
      :target (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}")
      :unnarrowed t)
   ))
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert))
  :config
  (org-roam-db-autosync-mode)
  )

;; ========================================================================== ;;
;;                                    Icons                                   ;;
;; ========================================================================== ;;

(use-package svg-lib
  :ensure t)

(window-divider-mode 1)

;; ========================================================================== ;;
;;                                Miscellaneous                               ;;
;; ========================================================================== ;;

(use-package tex
  :ensure auctex)

(use-package dashboard
  :ensure t
  :config
  ;; (dashboard-setup-startup-hook)
  (setq dashboard-center-content t)
  (setq dashboard-vertically-center-content nil)
  (setq dashboard-icon-type nil)
  (setq dashboard-startup-banner 'logo)
  (setq dashboard-set-navigator t)
  (setq initial-buffer-choice (lambda () (get-buffer-create "*dashboard*")))
  (setq dashboard-set-heading-icons nil)
  (setq dashboard-set-file-icons nil)
  ;; (dashboard-modify-heading-icons '((recents   . "file-text")
  ;;                                 (bookmarks . "book")))
  )

(setq scroll-conservatively 101)
(setq scroll-margin 2)

(use-package all-the-icons
  :config
  (set-fontset-font t 'unicode (font-spec :family "all-the-icons") nil 'prepend)
  (set-fontset-font t 'unicode (font-spec :family "file-icons") nil 'prepend)
  (set-fontset-font t 'unicode (font-spec :family "Material Icons") nil 'prepend)
  (set-fontset-font t 'unicode (font-spec :family "github-octicons") nil 'prepend)
  (set-fontset-font t 'unicode (font-spec :family "FontAwesome") nil 'prepend)
  (set-fontset-font t 'unicode (font-spec :family "Weather Icons") nil 'prepend)

  ;; (setq org-ellipsis (all-the-icons-material "arrow_drop_down"))
  :ensure t)


(let ((default-directory user-emacs-directory))
  (require 'cml (expand-file-name "cml.el"))
)

(defun on-make-frame ()
  (when (= (length (frames-on-display-list)) 1)
    ;; Mode line config
    (load-theme 'test-dark nil t)
    (load-theme 'test-light nil t)
    (let* (
	   (theme_variant "dark")
	   )
      (enable-theme (intern (format "test-%s" theme_variant)))
      )
    )
  )

(if (daemonp)
    (add-hook 'after-make-frame-functions (lambda (frame) (with-selected-frame frame (on-make-frame))))
  (on-make-frame)
  )
