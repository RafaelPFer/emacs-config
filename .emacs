;;; -*- lexical-binding: t -*-

;; --- Package setup (must come first) ---
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(setq package-selected-packages
      '(ef-themes magit orderless))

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
   '("d9f7c3faecd19bfbd85840b4331869c5a66af42161e221a51e06d9d7262ef80b"
     "5e2b82d4d3c794cdc1d46fe2a6ca54efed4df7caaefa3e80d6f566a9a24bc881"
     default))
 '(fringe-mode 0 nil (fringe))
 '(package-selected-packages '(ef-themes magit))
 '(scroll-bar-mode nil)
 '(tab-bar-mode t)
 '(tool-bar-mode nil)
 '(tooltip-mode nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "Menlo" :foundry "nil" :slant normal :weight regular :height 120 :width normal)))))

;; --- General settings ---
(setq make-backup-files nil          ; no file~
      auto-save-default nil          ; no #file#
      auto-save-list-file-prefix nil ; no ~/.emacs.d/auto-save-list/
      create-lockfiles nil)          ; no .#file

(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)

(add-to-list 'default-frame-alist '(fullscreen . fullboth))

(setq make-pointer-invisible t)

(setq ns-right-alternate-modifier 'nil)
(setq ns-alternate-modifier 'meta)

(add-hook 'prog-mode-hook #'display-line-numbers-mode)

(setq display-line-numbers-type 'visual)
(setq display-line-numbers-current-absolute t)

(customize-set-variable 'tab-bar-select-tab-modifiers '(meta))

;; --- Completion: Orderless + fuzzy ---
(setq completion-styles '(orderless basic)
      completion-category-overrides '((file (styles basic partial-completion)))
      completion-ignore-case t
      read-file-name-completion-ignore-case t
      read-buffer-completion-ignore-case t)

(with-eval-after-load 'orderless
  (setq orderless-matching-styles
        '(orderless-literal orderless-regexp orderless-flex)))
