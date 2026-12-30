;;; -*- lexical-binding: t -*-

;; --- Package setup (must come first) ---
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(setq package-selected-packages
      '(magit ef-themes orderless exec-path-from-shell vterm))

;; Install anything missing; only touches the network when needed.
(unless (seq-every-p #'package-installed-p package-selected-packages)
  (package-refresh-contents)
  (package-install-selected-packages t))

;; --- Custom-managed settings ---
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-enabled-themes '(ef-night))
 '(custom-safe-themes
   '("63340904038b5a6fae25d37273c53145d2dbf4fc2774cf14924e54e436c857bc"
     "ab1d5900c1e97bd93ebc6c6655f7ca1eefe25e2ffdecfb23011a1948e4b50652"
     "14aabaeb58706ef948a1608ee9b86634ed292d32c132c4dfda6d1b7f54f90fe0"
     "b44766971c458d0a1f68113b6cdce6e415120c2df14d390dbc33787e0ca616ae"
     "6a01667129c89ae75a3abaa47c16784693675c0b2fbff1b0493721345df74a92"
     "6843739510a2707c5b2822427bf11d46e952f09d8df8589ff577f5e3c4efd31a"
     "379ee3fee2d1f99c4f540befd9a09118e889125c97249b339a60d318d1be3ab0"
     "3bd6cfb9e99a7d1dca0df230bab6898d26b4ac21f13d1e1733c4d5ba241956a7"
     "d9f7c3faecd19bfbd85840b4331869c5a66af42161e221a51e06d9d7262ef80b"
     "5e2b82d4d3c794cdc1d46fe2a6ca54efed4df7caaefa3e80d6f566a9a24bc881"
     default))
 '(fringe-mode 0 nil (fringe))
 '(package-selected-packages '(magit))
 '(scroll-bar-mode nil)
 '(tab-bar-mode t)
 '(tool-bar-mode nil)
 '(tooltip-mode nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:background nil)))))

;; --- File settings ---
(setq make-backup-files nil          ; no file~
      auto-save-default nil          ; no #file#
      auto-save-list-file-prefix nil ; no ~/.emacs.d/auto-save-list/
      create-lockfiles nil)          ; no .#file

;; --- Code formating ---
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq c-default-style
      '((java-mode . "java")
	    (awk-mode . "awk")
	    (other . "stroustrup")))

;; --- Dired MacOS fix ---
(when (string= system-type "darwin")
  (setq dired-use-ls-dired nil))

;; --- Menu bar disabling ---
(menu-bar-mode -1)

;; --- Starting GUI version in fullscreen in MacOS ---
(add-to-list 'default-frame-alist '(fullscreen . fullboth))

(setq make-pointer-invisible t)

;; --- Disabling right option key in GUI version ---
(setq ns-right-alternate-modifier 'nil)
(setq ns-alternate-modifier 'meta)

;; --- Line numbers ---
(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'visual)
(setq display-line-numbers-current-absolute t)

;; --- Tab navigation ---
(customize-set-variable 'tab-bar-select-tab-modifiers '(super))
(setq tab-bar-tab-hints t)
(dotimes (i 9)
  (let ((n (1+ i)))
    (global-set-key (kbd (format "C-c %d" n))
                    (lambda ()
                      (interactive)
                      (tab-bar-select-tab n)))))

;; --- Completion: Orderless + fuzzy ---
(setq completion-styles '(orderless basic)
      completion-category-overrides '((file (styles basic partial-completion)))
      completion-ignore-case t
      read-file-name-completion-ignore-case t
      read-buffer-completion-ignore-case t)

(with-eval-after-load 'orderless
  (setq orderless-matching-styles
        '(orderless-literal orderless-regexp orderless-flex)))

;; --- Disabling startup screen ---
(setq inhibit-startup-screen t)

;; --- Terminal emulation ---
(use-package exec-path-from-shell
  :config
  (exec-path-from-shell-initialize))
(use-package vterm)
