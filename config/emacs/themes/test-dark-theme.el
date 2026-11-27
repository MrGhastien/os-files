;; -*- lexical-binding: t; -*-
(deftheme test-dark
  :family 'test
  :kind 'color-scheme
  :background-mode 'dark
  "Created 2022-05-07.")

(custom-theme-set-variables
 'test-dark
 '(evil-normal-state-cursor '(hbar "#fe8019"))
 '(evil-insert-state-cursor '(bar "#b8bb26"))
 '(evil-replace-state-cursor '(hollow "#b732de"))
 '(evil-visual-state-cursor '(box "turquoise"))
 '(evil-emacs-state-cursor '(hbar "#a575ec"))
 '(cml-visual-mode-bg (if (display-graphic-p)
                          "turquoise"
                        "blue"
                        ))
 '(cml-visual-mode-fg (if (display-graphic-p)
                          "#003b50"
                        "cyan"
                        ))
 '(cml-normal-mode-bg (if (display-graphic-p)
                          "#fe8300"
                        "red"
                        ))
 '(cml-normal-mode-fg (if (display-graphic-p)
                          "#801100"
                        "yellow"
                        ))
 '(cml-insert-mode-bg (if (display-graphic-p)
                          "#aff212"
                        "green"
                        )
                      )
 '(cml-insert-mode-fg (if (display-graphic-p)
                          "#005200"
                        "green"
                        ))
 '(cml-replace-mode-fg "#29005e")
 '(cml-modified-name-color "#fb4934")
 '(cml-read-only-name-color "#fe8019")

 '(ccls-sem-highlight-method 'overlay)
 '(ccls-sem-type-faces [font-lock-type-face])
 '(ccls-sem-variable-faces [default])
 '(ccls-sem-parameter-faces ['default])
 '(ccls-sem-macro-faces [chl-macro-face])

 '(window-divider-default-places 'right-only)
 '(window-divider-default-right-width 2)
 '(window-divider-default-bottom-width 1)

 '(lsp-ui-doc-border "#504b48")
 )

(let (
      (gruvbox-red "#fb4934")
      (gruvbox-orange "#fe8019")
      (gruvbox-yellow "#fabd2f")
      (gruvbox-green "#b8bb26")
      (gruvbox-cyan "#8ec07c")
      (gruvbox-blue "#83a598")
      (gruvbox-purple "#d3869b")
      (gruvbox-bg "#1d2021")
      (gruvbox-fg "#ebdbb2")

      (gruvbox-bg1 "#3c3836")

      (gruvbox-bg2 "#504945")
      )
  (custom-theme-set-faces
   'test-dark
                                        ; General ; :background "#1d2021" :foreground "#fbf1c0"
   `(default (
              (((min-colors 256)) . (:background ,gruvbox-bg :foreground ,gruvbox-fg :weight medium :width expanded :height 115 :family "Iosevka Curly"))
              (((type tty) (min-colors 8)) . (:background "black" :foreground "white"))
              )
             )
   `(variable-pitch ((t (:inherit default :family "Libertinus Sans" :width normal :weight normal :slant normal :height 140))))
   `(fixed-pitch ((t (:inherit default :family "Iosevka Curly" :height 130))))
   `(error ((t (:foreground "red" :weight ultrabold :underline nil))))
   `(link ((t (:foreground ,gruvbox-green :underline nil))))
   `(fringe ((t (:background "#3c3836"))))
   `(line-number ((t (:background "#3a3432" :foreground "#7c6f64"))))
   `(line-number-current-line (
                               (((min-colors 256)) (:background "#504945" :foreground ,gruvbox-orange))
                               (((type tty) (min-colors 8)) (:background "red" :foreground "yellow" :weight black))
                               )
                              )
   `(line-number-major-tick ((t (:inherit (line-number) :foreground "#bdae93" :weight bold))))
   `(line-number-minor-tick ((t (:inherit (line-number) :foreground "#928374" :weight bold))))
   `(mode-line ((t (:height 110 :foreground "#fbf1c7" :background "#303030" :family "Roboto Mono"))))
   `(mode-line-inactive ((t (:inherit mode-line :foreground "#928374"))))
                                        ;`(mode-line-inactive ((t (:inherit mode-line :box ( :line-width (-1 . 6) :color "#333") :foreground "gray30" :background "#282828"))))
   `(highlight (
                (((min-colors 256)) (:inherit link :foreground unspecified :background ,gruvbox-bg1 :underline t))
                (((type tty) (min-colors 8)) (:background "blue" :foreground "white"))
                )
               )
   `(hl-line (
              (((min-colors 256)) (:background "#323335" :inherit nil))
              (((type tty) (min-colors 8)) (:background "cyan" :foreground "black" :inherit nil))
              )
             )
   `(minibuffer-prompt ((t (:foreground ,gruvbox-green :weight bold :family "Roboto Mono"))))
   `(region (
             (((min-colors 256)) (:background "#4a4742" :extend t))
             (((type tty) (min-colors 8)) (:background "blue" :foreground "white"))
             )
            )

   `(ivy-current-match ((t (:background "#65a7e2" :foreground "black" :extend t))))
   `(ivy-org ((t (:inherit default :foreground ,gruvbox-yellow))))
   `(ivy-highlight-face ((t (:inherit unspecified :foreground unspecified :background ,gruvbox-bg1))))
   `(ivy-minibuffer-match-highlight ((t (:inherit unspecified :foreground unspecified :background ,gruvbox-bg1))))

   `(window-divider ((t (:foreground "#504b48"))))
   `(shadow (
             (((type tty)) (:inherit font-lock-comment-face))
             )
            )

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
                                            :foreground "#928374"
                                            ))
                             ))

                                        ; Dired
   `(ff-dired ((t (:inherit default :weight regular))))
   `(dired-directory ((t (:inherit ff-dired))))
   `(dired-marked ((t (:foreground "#f25c54" :weight bold :inherit ff-dired))))
   `(dired-flagged ((t (:background "#f25c54" :foreground "gray10" :weight ultrabold :inherit ff-dired))))
   `(dired-symlink ((t (:foreground "turquoise" :inherit ff-dired))))
   `(dired-broken-symlink ((t (:foreground "turquoise" :strike-through t :inherit ff-dired))))

                                        ; Treemacs
   `(ff-treemacs ((t (:family "Iosevka Curly" :weight medium))))
   `(treemacs-directory-face ((t (:inherit ff-treemacs))))
   `(treemacs-file-face ((t (:inherit ff-treemacs))))
   `(treemacs-git-ignored-face ((t (:inherit (treemacs-file-face font-lock-comment-face)))))
   `(treemacs-git-modified-face ((t (:inherit treemacs-file-face :foreground ,gruvbox-blue))))
   `(treemacs-git-renamed-face ((t (:inherit treemacs-file-face :foreground "#d65d0e"))))
   `(treemacs-git-untracked-face ((t (:inherit treemacs-file-face :foreground ,gruvbox-red))))
   `(treemacs-git-added-face ((t (:inherit treemacs-file-face :foreground ,gruvbox-cyan))))
   `(treemacs-root-face ((t (:height 1.2 :weight bold :inherit (treemacs-directory-face font-lock-constant-face)))))
   `(treemacs-all-the-icons-file-face ((t (:height 130 :foreground "#928374"))))
   `(treemacs-all-the-icons-root-face ((t (:height 130 :foreground ,gruvbox-orange))))

                                        ; Font lock
   `(font-lock-builtin-face (
                             (((min-colors 256)) . (:foreground ,gruvbox-orange))
                             (((type tty) (min-colors 8)) . (:foreground "red" :weight bold))
                             )
                            )
   `(font-lock-function-name-face (
                                   (((min-colors 256)) (:foreground ,gruvbox-green :weight ultra-bold))
                                   (((type tty) (min-colors 8)) (:foreground "green" :weight ultra-bold))
                                   )
                                  )
   `(font-lock-keyword-face ((t (:foreground ,gruvbox-red))))
   `(font-lock-type-face (
                          (((min-colors 256)) (:foreground ,gruvbox-yellow :weight bold))
                          (((type tty) (min-colors 8)) (:foreground "yellow" :weight bold))
                          )
                         )
   `(font-lock-variable-name-face (
                                   (((min-colors 256)) (:foreground ,gruvbox-blue))
                                   (((type tty) (min-colors 8)) (:foreground "cyan"))
                                   )
                                  )
   `(font-lock-property-name-face ((t (:inherit font-lock-variable-name-face :slant italic))))
   `(font-lock-string-face (
                            (((min-colors 256)) (:foreground ,gruvbox-green :slant italic))
                            (((type tty) (min-colors 256)) (:foreground "green" :weight bold))
                            )
                           ) ;8ec07c
   `(font-lock-constant-face ((t (:inherit font-lock-variable-name-face :weight semi-bold :foreground ,gruvbox-purple))))
   `(font-lock-number-face ((t (:inherit font-lock-constant-face))))
   `(font-lock-comment-face ((t (:foreground "gray50" :width expanded :slant italic))))
   `(font-lock-negation-char-face ((t (:weight normal :inherit font-lock-keyword-face))))
   `(font-lock-doc-face ((t (:inherit font-lock-comment-face))))
   `(font-lock-punctuation-face ((t (:inherit font-lock-builtin-face))))
   `(font-lock-operator-face ((t (:inherit font-lock-builtin-face))))
   `(font-lock-preprocessor-face ((t (:foreground ,gruvbox-cyan))))
   `(ccls-sem-member-face ((t (:slant normal :foreground ,gruvbox-blue))))
   `(ccls-sem-static-face ((t (:weight bold))))
   `(chl-number-face ((t (:weight normal :foreground ,gruvbox-purple))))
   `(eglot-highlight-symbol-face ((t (:inverse-video t))))

   `(lsp-ui-doc-background ((t (:background "#32302f"))))
   `(lsp-ui-doc-header ((t (:background ,gruvbox-red :foreground "#282828"))))

   `(company-tooltip ((t (:background "#32302f" :extend t))))
   `(company-tooltip-annotation ((t (:foreground ,gruvbox-orange :slant italic))))
   `(company-box-scrollbar ((t (:background ,gruvbox-orange))))
   `(company-tooltip-selection (
                                (((min-colors 256)) (:background "#504945"))
                                (((type tty) (min-colors 8)) (:background "blue" :foregroudn "white"))
                                )
                               )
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
   `(org-document-title ((t (:foreground ,gruvbox-cyan :weight bold :height 300))))
   `(org-hide ((t (:foreground "#282828"))))
   `(org-block ((t (:inherit fixed-pitch :foreground nil :background "#1d2021" :extend t)))) ;171919
   `(org-code ((t (:inherit (fixed-pitch) :background "#1d2021"))))
   `(org-drawer ((t (:inherit fixed-pitch :foreground ,gruvbox-blue :height 0.85 :slant italic))))
   `(org-verbatim ((t (:inherit (fixed-pitch)))))
   `(org-checkbox ((t (:inherit fixed-pitch :foreground "#689d6a" :weight bold))))
   `(org-table ((t (:inherit (fixed-pitch)))))
   `(org-meta-line ((t (:inherit (font-lock-comment-face fixed-pitch) :background "#1d2021" :extend t))))
   `(org-document-info-keyword ((t (:inherit (shadow fixed-pitch)))))
   `(org-special-keyword ((t (:inherit fixed-pitch :foreground "#689d6a" :slant italic :weight bold :height 0.75))))
   `(org-todo ((t (:weight extrabold :foreground ,gruvbox-yellow))))
   `(org-done ((t (:weight extrabold :foreground "#6eeb42"))))
   `(org-headline-done ((t (:foreground "#a89984"))))
   `(org-date ((t (:inherit (link org-special-keyword) :underline nil :foreground nil :height unspecified))))
   `(org-agenda-date ((t (:foreground "#fbf1c0" :family "Cantarell"))))
   `(org-agenda-date-today ((t (:inherit org-agenda-date :underline t))))
   `(org-agenda-structure ((t (:family "Cantarell" :height 160 :weight ultrabold :foreground ,gruvbox-red))))
   `(org-agenda-done ((t (:foreground "#96eb42"))))
   `(org-upcoming-deadline ((t (:inherit fixed-pitch :slant italic :foreground "#d65d0e"))))
   `(org-upcoming-distant-deadline ((t (:inherit org-upcoming-deadline :slant normal :foreground "#3c3836"))))
   `(org-time-grid ((t (:foreground "#7c6f64"))))
   `(org-agenda-current-time ((t (:inherit org-time-grid :weight extrabold))))
   `(org-link ((t (:inherit link))))
   `(mg/org-bug ((t (:inherit org-todo :foreground ,gruvbox-purple))))
   `(mg/org-crash ((t (:inherit org-todo :foreground ,gruvbox-red))))
   `(org-ellipsis ((t (:foreground ,gruvbox-bg2 :height 0.75))))

   ;; Dashboard
   `(dashboard-heading ((t (:inherit variable-pitch :foreground ,gruvbox-orange :weight semi-bold))))
   `(dashboard-no-items-face ((t (:inherit variable-pitch :slant italic))))
   `(dashboard-items-face ((t (:inherit fixed-pitch))))
   `(dashboard-banner-logo-title ((t (:inherit variable-pitch))))
   `(dashboard-footer-face ((t (:inherit (font-lock-comment-face variable-pitch)))))


   ;; Tree sitter
   `(tree-sitter-hl-face:type.builtin ((t (:inherit font-lock-keyword-face))))
   `(tree-sitter-hl-face:variable.builtin ((t (:inherit font-lock-keyword-face))))
   `(tree-sitter-hl-face:property (
                                   (default (:inherit font-lock-variable-name-face))
                                   (((min-colors 256)) (:slant italic))
                                   )
                                  )
   `(tree-sitter-hl-face:operator ((t (:foreground ,gruvbox-orange))))
   `(tree-sitter-hl-face:punctuation ((t (:foreground ,gruvbox-orange))))
   `(tree-sitter-hl-face:function.call ((t (:inherit font-lock-function-name-face :foreground unspecified))))
   `(tree-sitter-hl-face:label ((t (:foreground ,gruvbox-blue))))

   ;; which key
   `(help-key-binding ((t (:inherit fixed-pitch :foreground ,gruvbox-cyan :background "#3c3836" :box (:line-width (-1 . -1) :color "#504b48")))))
   `(which-key-key-face ((t (:foreground ,gruvbox-orange :weight bold))))
   `(which-key-command-description-face ((t (:inherit default ))))
   `(which-key-group-description-face ((t (:foreground ,gruvbox-green ))))
   `(which-key-separator-face ((t (:slant normal :foreground ,gruvbox-cyan))))
   )
  )

(provide-theme 'test-dark)
