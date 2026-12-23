;;; packages.el --- rexel layer packages file for Spacemacs.  -*- lexical-binding: t; -*-

;;; Code:

(defconst rexel-packages
  '(websocket
    (rexel :location (recipe :fetcher github
                             :repo "dakra/rexel"
                             :files ("lisp/*.el"))))
  "The list of Lisp packages required by the rexel layer.")

(defun rexel/init-websocket ()
  (use-package websocket
    :defer t))

(defun rexel/init-rexel ()
  (use-package rexel
    :defer t
    :commands (rexel
               rexel-attach
               rexel-new-session
               rexel-detach
               rexel-sync-layout)
    :init
    ;; Leave live Rex/opencode blocks running instead of closing them when buffers
    ;; are killed (including via `persp-autokill-buffer-on-remove' 'kill-weak).
    (setq rexel-kill-buffer-action 'keep
          rexel-attach-display 'ask)
    (spacemacs/declare-prefix "atr" "rexel")
    (spacemacs/set-leader-keys
      "atra" 'rexel-attach
      "atrn" 'rexel-new-session
      "atrr" 'rexel
      "atrp" 'rexel-project
      "atrd" 'rexel-detach
      "atr=" 'rexel-sync-layout))
  ;; Keep `rexel-project' autoloads targeting rexel-project.el rather than rexel.el.
  (use-package rexel-project
    :defer t
    :commands (rexel-project
               rexel-project-new
               rexel-project-kill)))

;;; packages.el ends here
