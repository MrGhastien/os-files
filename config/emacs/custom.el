;; -*- lexical-binding: t; -*-
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("87a22fb4a154d6b2003589ba71593671ee82cab085281734d6111bc10e6757fe"
     "61a3065e851814599a2eb3b48794bd7e165db4f02fdb4813acd8b14af4842ced"
     "5ab3fe77f94efa58c555950c8557a70b009a58be900b3a3ba63d8830a377fecd"
     default))
 '(ibuffer-saved-filter-groups
   '(("main-config" ("C programs" (mode . c-ts-mode))
      ("Documents" (saved . "text document"))
      ("Directories" (mode . dired-mode))
      ("Special buffers" (starred-name)))))
 '(ibuffer-saved-filters
   '(("programming"
      (or (derived-mode . prog-mode) (mode . ess-mode)
          (mode . compilation-mode)))
     ("text document"
      (and (derived-mode . text-mode) (not (starred-name))))
     ("TeX"
      (or (derived-mode . tex-mode) (mode . latex-mode)
          (mode . context-mode) (mode . ams-tex-mode)
          (mode . bibtex-mode)))
     ("web"
      (or (derived-mode . sgml-mode) (derived-mode . css-base-mode)
          (derived-mode . js-base-mode)
          (derived-mode . typescript-ts-base-mode) (mode . js2-mode)
          (derived-mode . haml-mode) (mode . sass-mode)))
     ("gnus"
      (or (mode . message-mode) (mode . mail-mode)
          (mode . gnus-group-mode) (mode . gnus-summary-mode)
          (mode . gnus-article-mode)))))
 '(package-selected-packages
   '(all-the-icons auctex company counsel dashboard devicetree-ts-mode
                   evil-collection f general hydra indent-bars
                   ivy-rich ligature org-modern org-roam org-roam-ui
                   svg-lib visual-fill-column)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
