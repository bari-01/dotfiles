;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:

(setq doom-font (font-spec :family "JetBrainsMono" :size 11.0);; :weight 'semi-light)
      doom-variable-pitch-font (font-spec :family "JetBrainsMono" :size 14.0))

;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!
;;
;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-laserwave)
;; Specify both a dark and light theme, like so and Doom will choose which one
;; to load based on your system light/dark setting:
;;
;;   (setq doom-theme '(doom-one   . doom-one-light))   ; (DARK . LIGHT)
;;
;; If you want more pro-active theme switching based on OS light/dark mode, look
;; up the `auto-dark' package.

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative)
(setq confirm-kill-emacs nil)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")
;;(after! org
;;  (setq org-element-cache-persistent nil))
;;(after! recentf
;;  (remove-hook 'kill-emacs-hook #'recentf-cleanup))
;;(after! recentf
;;  (setq recentf-keep
;;        '(file-remote-p file-readable-p)))
;;(after! recentf
;;  (customize-set-variable 'recentf-auto-cleanup 'never)
;;  (remove-hook 'kill-emacs-hook #'recentf-cleanup))
;;(setq org-element-cache-persistent nil)
(remove-hook 'kill-emacs-hook #'savehist-autosave)
(setq eaf-python-command
      (expand-file-name "~/.local/share/eaf-venv/bin/python"))
(add-to-list 'load-path "/home/a/.config/emacs/.local/straight/repos/eaf")
(require 'eaf)
;;(require 'eaf-browser)
(require 'eaf-pdf-viewer)
(require 'eaf-music-player)
;;;;(require 'eaf-video-player)
;;;;(require 'eaf-image-viewer)
(require 'eaf-markdown-previewer)
;;;;(require 'eaf-org-previewer)
;;;;(require 'eaf-camera)
(require 'eaf-git)
(require 'eaf-system-monitor)
(require 'eaf-file-sender)
(require 'eaf-jupyter)
(require 'eaf-pyqterminal)
;;(require 'eaf-video-editor)
;;(add-to-list 'TeX-command-list '("XeLaTeX" "%`xelatex --synctex=1%(mode)%' %t" TeX-run-TeX nil t))
;;(add-to-list 'TeX-view-program-list '("eaf" eaf-pdf-synctex-forward-view))
;;(add-to-list 'TeX-view-program-selection '(output-pdf "eaf"))

(use-package eglot
  :hook ((python-mode . eglot-ensure)
         (js-mode . eglot-ensure)
         (typescript-mode . eglot-ensure)
         (rust-ts-mode . eglot-ensure)
         (c-mode . eglot-ensure)))

(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               `((python-mode python-ts-mode)
                 . (,(expand-file-name "~/.config/doom/venv/bin/pylsp")))))

(after! python
  (setq-default eglot-workspace-configuration
                '(:pylsp (:plugins (:rope (:enabled t)
                                    :pylsp_rope (:enabled t))))))
;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
;;

;;(when (and (executable-find "wl-copy") (executable-find "wl-paste"))
;;  (setq interprogram-cut-function
;;        (lambda (text &optional push)
;;          (let ((process-connection-type nil))
;;            (let ((proc (start-process "wl-copy" "*Messages*" "wl-copy" "-f" "-n")))
;;              (process-send-string proc text)
;;              (process-send-eof proc)))))
;;  (setq interprogram-paste-function
;;        (lambda ()
;;          (shell-command-to-string "wl-paste -n | tr -d '\r'"))))

(defun my/eval-to-kill-ring (expr)
  (interactive "xEvaluate expression: ")
  (let ((result (eval expr)))
    (kill-new (prin1-to-string result))
    (message "Copied: %s" result)))

;;(defvar my/hook-timing-file
;;  (expand-file-name "hook-timings.log" user-emacs-directory))
;;
;;(defvar my/hook-timing-instrumented nil)
;;
;;(defun my/hook-timing-log (format-string &rest args)
;;  (with-temp-buffer
;;    (insert (format-time-string "%F %T "))
;;    (insert (apply #'format format-string args) "\n")
;;    (write-region
;;     (point-min) (point-max)
;;     my/hook-timing-file t 'silent)))
;;
;;(defun my/hook-timing-around (hook fn orig-fn &rest args)
;;  (my/hook-timing-log "START %S %S" hook fn)
;;  (let ((started (float-time)))
;;    (unwind-protect
;;        (apply orig-fn args)
;;      (my/hook-timing-log
;;       "END %S %S %.3fs"
;;       hook fn (- (float-time) started)))))
;;
;;(defun my/hook-timing-instrument (hook)
;;  (dolist (fn (and (boundp hook) (symbol-value hook)))
;;    (when (and (symbolp fn) (fboundp fn))
;;      (let ((key (list hook fn)))
;;        (unless (member key my/hook-timing-instrumented)
;;          (advice-add
;;           fn :around
;;           (apply-partially
;;            #'my/hook-timing-around hook fn))
;;          (push key my/hook-timing-instrumented))))))
;;
;;(defun my/hook-timing-instrument-shutdown ()
;;  (my/hook-timing-instrument 'kill-emacs-hook))
;;
;;(with-temp-file my/hook-timing-file
;;  (insert "Emacs hook timing diagnostic\n"))
;;
;;;; Instrument startup hooks before they execute.
;;(my/hook-timing-instrument 'after-init-hook)
;;(my/hook-timing-instrument 'emacs-startup-hook)
;;
;;;; Instrument shutdown hooks after startup has completed.
;;(add-hook 'emacs-startup-hook
;;          #'my/hook-timing-instrument-shutdown t)
;;
;;
;;(defvar my/exit-trace-file
;;  (expand-file-name "exit-hooks.log" user-emacs-directory))
;;
;;(defun my/exit-trace-write (line)
;;  (write-region line nil my/exit-trace-file t 'silent))
;;
;;(defun my/exit-trace-around (hook fn orig &rest args)
;;  (let ((start (float-time)))
;;    (my/exit-trace-write
;;     (format "START %s %s\n" hook fn))
;;    (unwind-protect
;;        (apply orig args)
;;      (my/exit-trace-write
;;       (format "END %s %s %.3fs\n"
;;               hook fn (- (float-time) start))))))
;;
;;(defun my/trace-exit-hooks ()
;;  (interactive)
;;  (with-temp-file my/exit-trace-file
;;    (insert "Shutdown diagnostic\n"))
;;  (dolist (hook '(kill-emacs-query-functions kill-emacs-hook))
;;    (dolist (fn (and (boundp hook) (symbol-value hook)))
;;      (when (and (symbolp fn) (fboundp fn))
;;        (advice-add
;;         fn :around
;;         (apply-partially #'my/exit-trace-around hook fn)))))
;;  (message "Shutdown tracing enabled"))

;;(setq initial-buffer-choice (lambda () (get-buffer-create "*scratch*")))
(setq initial-buffer-choice
      (lambda ()
        (if (or (buffer-file-name) (derived-mode-p 'dired-mode))
            (current-buffer)
          (get-buffer-create "*scratch*"))))

(add-hook 'eglot-managed-mode-hook
          (lambda ()
            (eglot-inlay-hints-mode -1)))

(setq eglot-ignored-server-capabilities '(:documentOnTypeFormattingProvider))

(defun my-c-indent-setup ()
  (c-set-style "linux")
  (setq-local c-basic-offset 4)
  (setq-local c-electric-flag t)
  (c-toggle-electric-state 1)
  (c-set-offset 'defun-open 0)
  (c-set-offset 'substatement-open 0)
  (c-set-offset 'inline-open 0)
  (c-set-offset 'block-open 0)
  (c-set-offset 'brace-list-open 0)
  (c-set-offset 'defun-close 0)
  (local-set-key "{" #'c-electric-brace)
  (local-set-key "}" #'c-electric-brace))

(add-hook 'c-mode-common-hook #'my-c-indent-setup t)

(add-hook! '(c-mode-hook
             c++-mode-hook
             js-mode-hook
             js2-mode-hook
             rjsx-mode-hook)
           #'turn-off-smartparens-mode)

(setq auto-save-file-name-transforms '((".*" "~/.emacs-bk/" t)))
(setq backup-directory-alist '((".*" . "~/.emacs-bk/")))

(defun my/eval-to-kill-ring (expr)
  (interactive "xEvaluate expression: ")
  (let ((result (eval expr)))
    (kill-new (prin1-to-string result))
    (message "Copied: %s" result)))

(defun my/save-switch ()
  "Save current buffer, prompt for a new buffer, and delete the old one cleanly."
  (interactive)
  (let ((old-buf (current-buffer)))
    (when (buffer-file-name old-buf)
      (save-buffer))
    ;; Prompt for the new buffer FIRST while keeping the split intact
    (call-interactively #'switch-to-buffer)
    ;; Only kill the old buffer if you actually switched to a different one
    (unless (eq old-buf (current-buffer))
      (kill-buffer old-buf))))

(global-tab-line-mode 1)
