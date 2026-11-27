;; -*- lexical-binding: t; -*-
(deftheme test-light
  :family 'test
  :kind 'color-scheme
  :background-mode 'light
  "Created 2022-05-07.")

(custom-theme-set-variables
 'test-light
 '(evil-normal-state-cursor '(hbar "#fe8019"))
 '(evil-insert-state-cursor '(bar "#b8bb26"))
 '(evil-replace-state-cursor '(hollow "#b732de"))
 '(evil-visual-state-cursor '(box "turquoise"))
 '(evil-emacs-state-cursor '(hbar "#a575ec"))
 '(cml-visual-mode-bg "turquoise")
 '(cml-visual-mode-fg "#003b50")
 '(cml-normal-mode-bg "#fe8300")
 '(cml-normal-mode-fg "#801100")
 '(cml-insert-mode-bg "#aff212")
 '(cml-insert-mode-fg "#005200")
 '(cml-replace-mode-fg "#29005e")
 '(cml-modified-name-color "#cc241d")
 '(cml-read-only-name-color "#b57614")

 '(ccls-sem-highlight-method 'font-lock)
 '(ccls-sem-type-faces [font-lock-type-face])
 '(ccls-sem-variable-faces [default])
 '(ccls-sem-macro-faces [chl-macro-face])

 '(window-divider-default-places 'right-only)
 '(window-divider-default-right-width 2)
 '(window-divider-default-bottom-width 1)

 '(lsp-ui-doc-border "#504b48")
 )
(let (
      (gruvbox-red "#cc241d")
      (gruvbox-orange "#d65d0e")
      (gruvbox-yellow "#b57614")
      (gruvbox-green "#98971a")
      (gruvbox-cyan "#689d6a")
      (gruvbox-blue "#458588")
      (gruvbox-purple "#b16286")

      (gruvbox-bg "#f9f5d7")
      (gruvbox-fg "#3c3836")
      (gruvbox-bg1 "#ebdbb2")
      (gruvbox-bg0 "#fbf1c7")
      (gruvbox-bg2 "#d5c4a1")
      (gruvbox-bg3 "#bdae93")
      (gruvbox-bg4 "#a89984")
      (gruvbox-gray "#928374")

      (gruvbox-dark-cyan "#427b58")
      (gruvbox-dark-purple "#8f3f71")
      (gruvbox-dark-green "#79740e")
      )
  (custom-theme-set-faces
   'test-light
                                        ; General ; :background "#f9f5d7"
   `(default ((t (:background ,gruvbox-bg0 :foreground ,gruvbox-fg :weight medium :width expanded :height 115 :family "Iosevka Curly"))))
   `(variable-pitch ((t (:inherit default :family "Libertinus Serif" :width normal :weight normal :slant normal :height 140))))
   `(fixed-pitch ((t (:inherit default :family "Iosevka Curly" :height 130))))
   `(error ((t (:foreground "#dd0006" :weight ultrabold :underline nil))))
   `(link ((t (:foreground ,gruvbox-dark-green :underline nil))))
   `(fringe ((t (:background ,gruvbox-bg1))))
   `(line-number ((t (:background ,gruvbox-bg1 :foreground "#7c6f64"))))
   `(line-number-current-line ((t (:background "#f9f9ec" :foreground ,gruvbox-orange))))
   `(line-number-major-tick ((t (:inherit (line-number) :foreground "#665c54" :weight bold))))
   `(line-number-minor-tick ((t (:inherit (line-number) :weight bold))))
                                        ;`(mode-line ((t (:box (:line-width (-1 . 6) :color "#f0ece1") :height 120 :foreground "#3c3836" :background "#f0ece1" :family "Fira Code"))))
   `(mode-line ((t (:height 110 :foreground "#3c3836" :background ,gruvbox-bg1 :family "Roboto Mono" :width normal))))
   `(mode-line-inactive ((t (:inherit mode-line :foreground "#99938c"))))
   `(highlight ((t (:inherit link :foreground unspecified :background ,gruvbox-bg1 :underline t))))
   `(hl-line ((t (:background "#f9f5d7" :inherit nil))))
   `(minibuffer-prompt ((t (:foreground "#af3a0a" :weight bold :family "Iosevka Curly"))))
   `(region ((t (:background "#a4d6e0" :extend t))))

   `(cml-modeline-default (
                           (t . (:inherit mode-line))
                           ))

   `(cml-modeline-primary (
                           (t . (:inherit mode-line
                                          :weight bold
                                          ))
                           ))
   `(cml-modeline-secondary (
                             (t . (:inherit mode-line
                                            :slant italic

                                            :foreground "#99938c"
                                            ))
                             ))

   `(ivy-current-match ((t (:foreground unspecified :underline t :background "#bec037"))))
   `(ivy-org ((t (:inherit default :foreground ,gruvbox-yellow))))
   `(ivy-highlight-face ((t (:inherit unspecified :foreground unspecified :background ,gruvbox-bg1))))
   `(ivy-minibuffer-match-highlight ((t (:inherit unspecified :foreground unspecified :background ,gruvbox-bg1))))

   `(ivy-minibuffer-match-face-1 ((t (:foreground ,gruvbox-fg :background "gray90"))))
   `(ivy-minibuffer-match-face-2 ((t (:foreground ,gruvbox-bg :background ,gruvbox-red))))
   `(ivy-minibuffer-match-face-3 ((t (:foreground ,gruvbox-fg :background ,gruvbox-cyan))))
   `(ivy-minibuffer-match-face-4 ((t (:foreground ,gruvbox-fg :background ,gruvbox-purple))))

   `(counsel-active-mode ((t (:slant italic :weight bold))))

   `(window-divider ((t (:foreground "#504b48"))))

                                        ; Dired
   `(ff-dired ((t (:inherit fixed-pitch :height 110))))
   `(dired-directory ((t (:inherit default))))
   `(dired-marked ((t (:foreground "#f25c54" :weight bold :inherit ff-dired))))
   `(dired-flagged ((t (:background "#f25c54" :foreground "gray10" :weight ultrabold :inherit ff-dired))))
   `(dired-symlink ((t (:foreground "turquoise" :inherit ff-dired))))
   `(dired-broken-symlink ((t (:foreground "turquoise" :strike-through t :inherit ff-dired))))

                                        ; Treemacs
   `(ff-treemacs ((t (:family "Cantarell" :weight medium :height 130))))
   `(treemacs-directory-face ((t (:inherit ff-treemacs))))
   `(treemacs-file-face ((t (:inherit ff-treemacs))))
   `(treemacs-git-ignored-face ((t (:inherit (treemacs-file-face font-lock-comment-face)))))
   `(treemacs-git-modified-face ((t (:inherit treemacs-file-face :foreground "#83a598"))))
   `(treemacs-git-renamed-face ((t (:inherit treemacs-file-face :foreground ,gruvbox-orange))))
   `(treemacs-git-untracked-face ((t (:inherit treemacs-file-face :foreground "#fb4934"))))
   `(treemacs-git-added-face ((t (:inherit treemacs-file-face :foreground "#8ec07c"))))
   `(treemacs-root-face ((t (:height 1.2 :weight bold :inherit (treemacs-directory-face font-lock-constant-face)))))
   `(treemacs-all-the-icons-file-face ((t (:height 130 :foreground "#928374"))))
   `(treemacs-all-the-icons-root-face ((t (:height 130 :foreground "#fe8019"))))

                                        ; Font lock
   `(font-lock-builtin-face ((t (:foreground "#af3a03"))))
   `(font-lock-preprocessor-face ((t (:foreground ,gruvbox-dark-cyan))))

   `(font-lock-function-name-face ((t (:foreground ,gruvbox-dark-green :weight bold))))
   `(font-lock-keyword-face ((t (:foreground ,gruvbox-red))))
   `(font-lock-type-face ((t (:foreground ,gruvbox-yellow))))
   `(font-lock-variable-name-face ((t (:foreground "#076678"))))
   `(font-lock-variable-use-face ((t (:foreground unspecified))))
   `(font-lock-property-name-face ((t (:inherit font-lock-variable-name-face :slant italic))))
   `(font-lock-constant-face ((t (:inherit font-lock-variable-name-face :weight semi-bold :foreground ,gruvbox-dark-purple))))
   `(font-lock-number-face ((t (:weight regular :foreground ,gruvbox-dark-purple))))

   `(font-lock-string-face ((t (:foreground ,gruvbox-dark-green :slant italic)))) ;8ec07c
   `(font-lock-comment-face ((t (:foreground ,gruvbox-gray :width expanded :slant italic))))
   `(font-lock-comment-delimiter-face ((t (:inherit font-lock-comment-face :weight bold))))
   `(font-lock-doc-face ((t (:inherit font-lock-comment-face :slant normal))))

   `(font-lock-misc-punctuation-face ((t (:weight normal :foreground "#af3a03"))))
   `(font-lock-negation-char-face ((t (:weight normal :inherit font-lock-misc-punctuation-face))))
   `(font-lock-bracket-face ((t (:weight normal       :inherit font-lock-misc-punctuation-face))))
   `(font-lock-delimiter-face ((t (:weight normal     :inherit font-lock-misc-punctuation-face))))
   `(font-lock-operator-face ((t (:weight normal      :inherit font-lock-misc-punctuation-face))))

   `(ccls-sem-member-face ((t (:slant normal :foreground "#076678"))))
   `(ccls-sem-static-face ((t (:weight bold))))
   `(chl-number-face ((t (:weight normal :foreground ,gruvbox-dark-purple))))
   `(chl-macro-face ((t (:foreground ,gruvbox-purple))))

   `(lsp-ui-doc-background ((t (:background "#fffbdc"))))
   `(lsp-ui-doc-header ((t (:background "#282828" :foreground "#3c3836"))))
   
   `(company-tooltip ((t (:background "#fffbdc" :extend t))))
   `(company-tooltip-annotation ((t (:foreground ,gruvbox-orange :slant italic))))
   `(company-box-scrollbar ((t (:background ,gruvbox-orange))))
   `(company-tooltip-selection ((t (:background "#f9e3d0"))))
   `(company-tooltip-common ((t (:foreground ,gruvbox-orange :weight bold))))

                                        ; Latex
   `(font-latex-math-face ((t (:weight normal :foreground "#c1ffc8"))))
   `(font-latex-italic-face ((t (:inherit italic :foreground "misty rose"))))
   `(font-latex-script-char-face ((t (:foreground "cyan"))))
   `(italic ((t (:slant italic))))
   `(font-latex-sectioning-5-face ((t (:weight extra-bold :underline t :inherit font-lock-function-name-face))))

   `(outline-1 ((t (:foreground ,gruvbox-red    :weight extrabold))))
   `(outline-2 ((t (:foreground ,gruvbox-orange :weight bold))))
   `(outline-3 ((t (:foreground ,gruvbox-green :weight bold))))
   `(outline-4 ((t (:foreground ,gruvbox-yellow  :weight bold :slant italic))))
   `(outline-5 ((t (:foreground ,gruvbox-blue   :weight normal))))
   `(outline-6 ((t (:foreground ,gruvbox-purple :weight normal))))
   `(outline-7 ((t (:foreground ,gruvbox-orange   :slant italic))))
   `(outline-8 ((t (:foreground ,gruvbox-green :slant italic))))

                                        ; Org mode
   `(org-level-1 ((t (:inherit outline-1 :height 270))))
   `(org-level-2 ((t (:inherit outline-2 :height 240))))
   `(org-level-3 ((t (:inherit outline-3 :height 190))))
   `(org-level-4 ((t (:inherit outline-4 :height 170))))
   `(org-level-5 ((t (:inherit outline-5 :height 150))))
   `(org-level-6 ((t (:inherit outline-6 :height 140))))
   `(org-level-7 ((t (:inherit outline-7))))
   `(org-level-8 ((t (:inherit outline-8))))
   `(org-document-title ((t (:foreground ,gruvbox-dark-cyan :weight bold :height 300))))
   `(org-hide ((t (:foreground "#f9f5d7"))))
   `(org-block ((t (:inherit fixed-pitch :foreground nil :background "#fbf1c7" :extend t)))) ;171919
   `(org-code ((t (:inherit (fixed-pitch) :background nil))))
   `(org-drawer ((t (:inherit fixed-pitch :foreground ,gruvbox-blue))))
   `(org-verbatim ((t (:inherit (fixed-pitch)))))
   `(org-checkbox ((t (:inherit fixed-pitch :foreground ,gruvbox-dark-cyan :weight bold))))
   `(org-table ((t (:inherit (fixed-pitch)))))
   `(org-meta-line ((t (:inherit (font-lock-comment-face fixed-pitch) :background "#fbf1c7" :extend t))))
   `(org-document-info-keyword ((t (:inherit (shadow fixed-pitch)))))
   `(org-special-keyword ((t (:inherit fixed-pitch :foreground ,gruvbox-cyan)))) 
   `(org-property-value ((t (:inherit fixed-pitch :height 0.9)))) 
   `(org-todo ((t (:weight extrabold :foreground ,gruvbox-yellow))))
   `(org-headline-done ((t (:foreground "#a89984"))))
   `(org-date ((t (:inherit org-special-keyword :foreground "RoyalBlue2" :underline t))))
   `(org-agenda-date ((t (:foreground ,gruvbox-orange))))
   `(org-agenda-date-today ((t (:inherit org-agenda-date :underline t))))
   `(org-agenda-structure ((t (:height 160 :weight ultrabold :foreground "#076678"))))
   `(org-upcoming-deadline ((t (:inherit fixed-pitch :slant italic :foreground ,gruvbox-orange))))
   `(org-upcoming-distant-deadline ((t (:inherit org-upcoming-deadline :slant normal :foreground "#3c3836"))))
   `(org-time-grid ((t (:foreground "#928374"))))
   `(org-agenda-current-time ((t (:inherit org-time-grid :weight extrabold))))
   `(org-link ((t (:inherit link :foreground nil :underline nil))))
   `(mg/org-bug ((t (:inherit org-todo :foreground ,gruvbox-purple))))
   `(mg/org-crash ((t (:inherit org-todo :foreground ,gruvbox-red))))
   `(org-ellipsis ((t (:foreground ,gruvbox-bg3 :height 0.75))))

   ;; Tree Sitter
   `(tree-sitter-hl-face:type.builtin ((t (:inherit font-lock-keyword-face))))
   `(tree-sitter-hl-face:variable.builtin ((t (:inherit font-lock-keyword-face))))
   `(tree-sitter-hl-face:property ((t (:inherit font-lock-variable-name-face :slant italic))))
   `(tree-sitter-hl-face:operator ((t (:foreground ,gruvbox-dark-cyan))))
   `(tree-sitter-hl-face:punctuation ((t (:foreground "#af3a03"))))
   )
  )

(provide-theme 'test-light)
