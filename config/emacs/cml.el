;;; cml.el --- MrGhastien's Custom Mode Line (CML) -*- lexical-binding: t; -*-

;; Copyright (C) 2026 MrGhastien

;; Author:  <mrghastien@pc-raclette>
;; Keywords: frames, modeline

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; No comment.

;;; Code:
(require 'svg-lib)
(require 'all-the-icons)
(let ((default-directory user-emacs-directory))
  (require 'cml-faces (expand-file-name "cml-faces.el"))
)

(defvar cml-normal-name-color nil)
(defvar cml-modified-name-color "#de4f32")
(defvar cml-read-only-name-color "light goldenrod")

(defvar cml-normal-mode-bg "#ff8e31")
(defvar cml-insert-mode-bg "#98d64e")
(defvar cml-visual-mode-bg "#00ffff")
(defvar cml-replace-mode-bg "#b732de")
(defvar cml-emacs-mode-bg "#7f5ab6")

(defvar cml-normal-mode-fg "#ffffff")
(defvar cml-insert-mode-fg "#000000")
(defvar cml-visual-mode-fg "#000000")
(defvar cml-replace-mode-fg "#000000")
(defvar cml-emacs-mode-fg "#ffffff")

(defvar-local cml-major-mode nil)
(defvar-local cml-major-mode-txt nil)
(defvar-local cml-evil-mode-str "NORMAL")
(defvar-local cml-evil-mode-fg cml-normal-mode-fg)
(defvar-local cml-evil-mode-bg cml-normal-mode-bg)
(defvar-local cml-evil-mode-active-propertized nil)
(defvar-local cml-evil-mode-inactive-propertized nil)
(defvar-local cml-right-txt "")

(defvar-local cml-mode-icon "")

(defun cml-is-window-selected ()
  (and (mode-line-window-selected-p) (eq (frame-focus-state) t))
  )

(defun cml-propertize (propertized-vim-mode prefix primary secondary right)
  (let* (
         (space-up       +0.25)
         (space-down     -0.25)
         (buf-name (buffer-name))
         (pleft (concat
                 (propertize " " 'display `(raise ,space-up) 'face 'cml-modeline-default)
                 (propertize prefix 'face 'cml-modeline-default)
                 (if (string-empty-p prefix) "" (propertize " " 'face 'cml-modeline-default))
                 (propertize primary 'face 'cml-modeline-primary)
                 (propertize secondary 'face 'cml-modeline-secondary)
                 (propertize " " 'display `(raise ,space-down) 'face 'cml-modeline-default)
                 ))
         (right-len (string-pixel-width (format-mode-line right)))
         (padright (propertize " "
                               'face 'cml-modeline-secondary
                               'display
                               `(space :align-to (- right (,right-len)))
                               ))
         (txtright (propertize right
                               'face 'cml-modeline-secondary))
         )
         
    (concat 
     propertized-vim-mode
     pleft
     ;;(cml-padding propertized-vim-mode pleft pright)
     ;; 'mode-line-format-right-align
     padright
     txtright
     )
    )
  )


(defun cml-eol-format ()
  "Return a string representing the current line break encoding."
  (pcase (coding-system-eol-type buffer-file-coding-system)
    (0 "LF")
    (1 "CRLF")
    (2 "CR"))
  )

(defun cml-bg-color (active &optional inactive autoselect selection)
  (if (if autoselect (cml-is-window-selected) selection)
      (if active active (face-attribute 'mode-line ':background nil 'default))
      (if inactive inactive (face-attribute 'mode-line-inactive ':background nil 'default)))
  )

(defun cml-fg-color (active &optional inactive autoselect selection)
  (if (if autoselect (cml-is-window-selected) selection)
      (if active active (face-attribute 'mode-line ':foreground nil 'default))
      (if inactive inactive (face-attribute 'mode-line-inactive ':foreground nil 'default)))
  )


(defun cml-char-format ()
  (if (memq (coding-system-get buffer-file-coding-system :category) '(coding-category-undecided coding-category-utf-8))
      "UTF-8"
    (upcase (symbol-name (coding-system-get buffer-file-coding-system :name)))
    )
  )

(defun cml-count-percent-signs (string)
  (let ((count 0) (start-pos -1))
    (while (setq start-pos (string-search "%%" string (1+ start-pos)))
      (setq count (1+ count))
      )
    count
    )
  )

(defun cml-padding (vim_mode left right)
  (let* ((right-length (- (length right) (cml-count-percent-signs right)))
        (padding-length (- (/ (window-pixel-width) (window-font-width nil 'cml-modeline-default))
			               (length vim_mode) (length left) right-length
			               (/ (window-right-divider-width) (window-font-width nil 'cml-modeline-default))
                           )
                        ))
    (propertize (make-string (max 1 padding-length) ?\ )
                'face 'cml-modeline-default)
    )
  )

(defun cml-icon-for-buffer ()

  )

(defun cml-update-major (&rest _)
  (let ((icon (all-the-icons-icon-for-buffer)))
    (unless (symbolp icon)
      (setq cml-major-mode
	        (format " %s "
		            (propertize icon
                                'face `(:height 1.0 :family ,(all-the-icons-icon-family-for-buffer))
				                'help-echo (format "Major mode: `%s`" major-mode)
                                )))))
  )

(defun cml-update-major-txt (&rest _)
  (setq cml-major-mode-txt
        (propertize
         (format-mode-line mode-name)
         'face '(:weight bold))
        )
  )

  
(add-hook 'buffer-list-update-hook #'cml-update-major)
(add-hook 'buffer-list-update-hook #'cml-update-major-txt)
(add-hook 'after-change-major-mode-hook #'cml-update-major t)
(add-hook 'after-change-major-mode-hook #'cml-update-major-txt t)

(defun cml-propertize-buf-name (buf-name)
  (propertize buf-name
              'face `(:weight bold
                      :foreground ,(cml-fg-color (cond
							                      (buffer-read-only cml-read-only-name-color)
							                      ((buffer-modified-p) cml-modified-name-color)
							                      (t cml-normal-name-color))
                                             )
                              )
			  )
  )

;; ==== ICONS ====

(defun cml-propertize-icon (icon collection face &optional text &rest props)
  "Create an icon from svg ICON using svg-lib.
The resulting icon is actually TEXT with a display property specifying the icon,
with the face FACE.

If TEXT is nil, it is replaced with a single white space (\" \").
PROPS is a plist, used by svg-lib to create the icon."
  (let ((txt (if text text " "))
         (properties
          (map-merge 'plist
           props
           `(:collection ,collection :foreground ,(plist-get face :foreground) :background ,(plist-get face :background))
           )
          )
         )
    (propertize txt
                'display (svg-lib-icon icon properties)
                'face face
                )
    )
  )

(defvar cml-modif-icon nil)
(defvar cml-ro-icon nil)
(defvar cml-modif-icon-inactive nil)
(defvar cml-ro-icon-inactive nil)

;; We regenerate the icons each time we load a theme (colors might change).
;; This is better than using 'propertize' with ':eval' keys, the latter causing incredible amounts of lag.

(defun cml-on-theme-change (&optional name)
  "Rebuilds all cml icons, mainly to update colors."
  (setq cml-modif-icon
        (cml-propertize-icon "content-save" "material"
                             `(:foreground ,cml-modified-name-color :background ,(face-attribute 'mode-line :background nil 'default))
                             " "
                             :stroke 0
                             :padding 0
                             :margin 0
                             :scale 0.9
                             )
        )
  (setq cml-ro-icon
        (cml-propertize-icon "lock" "material"
                             `(:foreground ,cml-read-only-name-color :background ,(face-attribute 'mode-line :background nil 'default))
                             " "
                             :stroke 0
                             :padding 0
                             :margin 0
                             :scale 0.9
                             )
        )

  (setq cml-modif-icon-inactive
        (cml-propertize-icon "content-save" "material"
                             `(:foreground ,(face-attribute 'mode-line-inactive :foreground nil 'default)
                                           :background ,(face-attribute 'mode-line-inactive :background nil 'default))
                             " "
                             :stroke 0
                             :padding 0
                             :margin 0
                             :scale 0.9
                             )
        )
  (setq cml-ro-icon-inactive
        (cml-propertize-icon "lock" "material"
                             `(:foreground ,(face-attribute 'mode-line-inactive :foreground nil 'default)
                                           :background ,(face-attribute 'mode-line-inactive :background nil 'default))
                             " "
                             :stroke 0
                             :padding 0
                             :margin 0
                             :scale 0.9
                             )
        )

  (message "theme=%s, fg=%s, bg=%s" name cml-normal-mode-fg cml-normal-mode-bg)

  (pcase evil-state
    ('normal (cml-evil-normal))
    ('visual (cml-evil-visual))
    ('insert (cml-evil-insert))
    ('replace (cml-evil-replace))
    ('emacs (cml-evil-emacs))
    )

  (message "evil-fg=%s, evil-bg=%s" cml-evil-mode-fg cml-evil-mode-bg)
  (force-mode-line-update)
)

(add-hook 'enable-theme-functions #'cml-on-theme-change)

(defun cml-get-buf-icon ()
  (cond
   (buffer-read-only (if (cml-is-window-selected) cml-ro-icon cml-ro-icon-inactive))
   ((buffer-modified-p) (if (cml-is-window-selected) cml-modif-icon cml-modif-icon-inactive))
   (t "")
  )
)

(defun cml-update-evil (mode color fg)
  (setq cml-evil-mode-str mode)
  (setq cml-evil-mode-fg fg)
  (setq cml-evil-mode-bg color)

  (setq-local cml-evil-mode-active-propertized (cml-propertize-evil-mode mode nil))
  (setq-local cml-evil-mode-inactive-propertized (cml-propertize-evil-mode mode t))
  )

(defun cml-propertize-evil-mode (evil-mode-name &optional inactive)
  (cond
   ((string-empty-p evil-mode-name) "")
   ((string= (string-trim evil-mode-name) "--") (propertize
       (concat " " evil-mode-name " ")
       'face 'cml-modeline-primary
       ))
   (t (propertize
       (concat " " evil-mode-name " ")
       'face
       `(:inherit cml-modeline-primary
                  :background ,(cml-bg-color cml-evil-mode-bg nil (not inactive))
	              :foreground ,(cml-fg-color cml-evil-mode-fg nil (not inactive))
                  )
       ))
   )
  )

(defun cml-evil-normal ()
  (cml-update-evil "NORMAL" cml-normal-mode-bg cml-normal-mode-fg)
  )
(defun cml-evil-insert ()
  (cml-update-evil "INSERT" cml-insert-mode-bg cml-insert-mode-fg)
  )
(defun cml-evil-visual ()
  (cml-update-evil "VISUAL" cml-visual-mode-bg cml-visual-mode-fg)
  )
(defun cml-evil-replace ()
  (cml-update-evil "REPLACE" cml-replace-mode-bg cml-replace-mode-fg)
  )
(defun cml-evil-emacs ()
  (cml-update-evil "EMACS" cml-emacs-mode-bg cml-emacs-mode-fg)
  )

(add-hook 'evil-insert-state-entry-hook 'cml-evil-insert)
(add-hook 'evil-normal-state-entry-hook 'cml-evil-normal)
(add-hook 'evil-visual-state-entry-hook 'cml-evil-visual)
(add-hook 'evil-replace-state-entry-hook 'cml-evil-replace)
(add-hook 'evil-emacs-state-entry-hook 'cml-evil-emacs)

(defun cml-buffer-position ()
  "Returns a string displaying the current position of the cursor inside the current buffer."
  (let ( (formatted-string (format-mode-line "%l:%c %o")) )
        (if (string-suffix-p "%" formatted-string)
            (concat formatted-string "%")
            formatted-string
            )
    )
  )

(defun cml-default ()
  (cml-propertize
   (if (cml-is-window-selected) cml-evil-mode-active-propertized cml-evil-mode-inactive-propertized)
   (cml-get-buf-icon)
   (buffer-name)
   (concat " [" cml-major-mode-txt "] " )
   (concat " %l:%c %o - " (cml-char-format) " " (cml-eol-format))
   )
  ;; The modeline renderer may parse the string again to replace %-constructs. Because the `(format-mode-line "%o")` expression
  ;; Produces a % at the end of the string, the renderer tries to replace an invalid %-construct and eats characters.

  ;; Adding a '%' sign at the end of the positio string partially fixes the problem. Because 2 '%' signs are counted when
  ;; calculating the padding length, the padding is incorrect by 1...
)

(defun cml-readonly ()
  (cml-propertize
   " --"
   (cml-get-buf-icon)
   (buffer-name)
   (concat " [" cml-major-mode-txt "] " )
   (concat (cml-buffer-position) " ")
   )
  )

(defun cml-select-format ()
  (cond
   (buffer-read-only (cml-readonly))
   (t (cml-default))
   )
  )

(defun cml-set-modeline-format ()
  (message "Setting mode line format.")
  (cml-on-theme-change)
  (setq-default mode-line-format
        '((:eval
           (cml-select-format)
           ))
        )
  ;; (setq mode-line-format
  ;;               (list
  ;;                "%e"
  ;;                '(:eval (unless buffer-read-only (cml-get-evil-mode)))
  ;;                " "
  ;;                'cml-major-mode
  ;;                '(:eval (cml-get-buf-icon))
  ;;                " "
  ;;                '(:eval (cml-get-buf-name))
  ;;                '(:eval (cml-padding))
  ;;                " %l:%c %o "
  ;;                '(:eval (cml-eol-format))
  ;;                '(:eval (cml-char-format))
  ;;                cml-major-mode-txt
  ;;                "  "
  ;;                )
  ;;               )
  )

(cml-set-modeline-format)

(provide 'cml)
;;; cml.el ends here
