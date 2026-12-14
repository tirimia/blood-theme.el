;;; blood-theme.el --- Dark editorial theme inspired by blood-lang.org -*- lexical-binding: t; -*-

;; Copyright (C) 2026  Theodor-Alexandru Irimia

;; Author: Theodor-Alexandru Irimia <11174371+tirimia@users.noreply.github.com>
;; Maintainer: Theodor-Alexandru Irimia
;; Version: 1.0.0
;; Package-Requires: ((emacs "28.1"))
;; Homepage: https://github.com/tirimia/blood-theme.el
;; Keywords: faces, theme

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

;; A high-contrast, dark editorial theme inspired by the `.blood-sheet`
;; visual design system of https://blood-lang.org.
;;
;; Palette:
;; - Ground:       #0a0a0a (obsidian ink) with hairline rules (#1d1d1d, #262626)
;; - Foreground:   #e2e2e2 / #f0f0f0 code ink, #ffffff peak white for functions
;;                 and active headings, #8a8a8a / #686868 muted and dim ink
;; - Accent:       #dc1f3a signature blood crimson (keywords, selection, stamps,
;;                 cursor, active rules) with #f23652 / #ff4763 bright stops and
;;                 #36171f / #4c1f2e deep burgundy highlight surfaces
;; - Syntax:       #dc1f3a keywords, #a8a195 warm stone types, #ffffff functions
;;                 and attributes, #d1bc8c parchment sand strings and numbers,
;;                 #686868 italic comments and punctuation
;; - Typography:   Configured for "OpenMono Kinky" (with Condensed Medium for
;;                 headings when `blood-theme-condensed-headings' is non-nil).
;;
;; Usage:
;;   (use-package blood-theme
;;     :vc (:url "https://github.com/tirimia/blood-theme.el" :rev :newest)
;;     :init
;;     (setq blood-theme-font-height 160) ; optional, in tenths of a point
;;     :config
;;     (load-theme 'blood t))
;;
;; Or manually:
;;   (add-to-list 'custom-theme-load-path "/path/to/this/directory")
;;   (setq blood-theme-font-height 160) ; optional, set before loading
;;   (load-theme 'blood t)
;;
;; Set `blood-theme-font-height' (and other `blood-theme-*' options) in
;; `use-package''s `:init' block so they are in effect before the theme loads.
;;
;; For new frames to also default to OpenMono Kinky, you may add:
;;   (add-to-list 'default-frame-alist
;;                '(font . "OpenMono Kinky:pixelsize=16:weight=regular:slant=normal:width=normal:scalable=true"))

;;; Code:

(defgroup blood-theme nil
  "Customization options for the Blood theme."
  :group 'faces
  :prefix "blood-theme-")

(defcustom blood-theme-font-family "OpenMono Kinky"
  "Font family applied to `default', `fixed-pitch', and `variable-pitch'.
Set to nil to leave the current Emacs font family unchanged."
  :type '(choice (string :tag "Font family name")
                 (const :tag "Do not modify font family" nil))
  :group 'blood-theme)

(defcustom blood-theme-font-height nil
  "Optional font height for `default' in tenths of a point (e.g., 150 or 160).
Set before loading the theme (for example in `use-package' `:init').
When nil, the frame's existing font height is preserved."
  :type '(choice (integer :tag "Height in 1/10 pt")
                 (const :tag "Preserve frame height" nil))
  :group 'blood-theme)

(defcustom blood-theme-condensed-headings t
  "When non-nil, use condensed medium typography for major headings.
Mirrors the OpenMono Condensed heading treatment on blood-lang.org."
  :type 'boolean
  :group 'blood-theme)

(defcustom blood-theme-italic-comments t
  "When non-nil, render comments and docstrings in italics."
  :type 'boolean
  :group 'blood-theme)

(defcustom blood-theme-scale-headings t
  "When non-nil, scale Org, Markdown, and Info headings editorially."
  :type 'boolean
  :group 'blood-theme)

(deftheme blood
  "Dark editorial theme inspired by blood-lang.org and OpenMono Kinky.")

(let* ((class '((class color) (min-colors 89)))
       ;; Ground & surfaces (from .blood-sheet)
       (bg-ground      "#0a0a0a")  ; --bs-ground
       (bg-subtle      "#101010")
       (bg-hl          "#141414")
       (bg-panel       "#161616")
       (bg-elevated    "#1a1a1a")
       (bg-pill        "#1f1f1f")  ; .tp-pane-other
       (bg-bar         "#242429")  ; --rd-bar-dim

       ;; Hairlines & borders
       (border-hair    "#1d1d1d")  ; .bs-charts-head
       (border-rule    "#262626")  ; --rule
       (border-strong  "#383838")
       (border-active  "#4a4a4a")

       ;; Monochrome ink hierarchy
       (fg-peak        "#ffffff")  ; .tk-f, .tk-a, active tabs, headings
       (fg-head        "#f2f2f2")  ; --bs-head-ink
       (fg-code        "#f0f0f0")  ; .bs-code
       (fg-main        "#e2e2e2")  ; .blood-sheet pre
       (fg-prose       "#c8c8cc")  ; --tp-prose
       (fg-muted       "#8a8a8a")  ; --bs-ink-2
       (fg-dim         "#686868")  ; --bs-ink-3, .tk-c, .tk-p
       (fg-faint       "#555555")
       (fg-ghost       "#3a3a3a")

       ;; Blood crimson ramp (from --bs-red and .blood-sheet accents)
       (red-dark       "#b8162e")  ; .bs-fb-fill start
       (red-press      "#c0182f")
       (red-blood      "#dc1f3a")  ; --bs-red, .tk-k, ::selection, .bs-stamp
       (red-mid        "#e8324c")  ; .bs-fb-fill end
       (red-bright     "#f23652")  ; hover stamp / links
       (red-hot        "#ff4763")  ; .nb-line[data-hot] .nb-note-warn
       (red-wake       "#ff5c77")  ; .sw-wake
       (red-glow       "#ffc7d0")  ; .sw-glow
       (red-bg-subtle  "#220d13")
       (red-bg         "#36171f")  ; .rd-ink-bar:hover
       (red-bg-strong  "#4c1f2e")  ; deep burgundy surface
       (rose-dust      "#c08a9b")  ; .bs-k4-foot

       ;; Syntax neutrals & warm tones (exact .tk-* tokens)
       (stone          "#a8a195")  ; .tk-t (types)
       (sand           "#d1bc8c")  ; .tk-s, .tk-n (strings, numbers)
       (sand-bright    "#e8d5a8")
       (sand-gold      "#ffe6a3")
       (sand-bg        "#241f14")
       (sand-bg-strong "#362d1b")

       ;; Restrained mineral tones for semantic diffs / diagnostics / ANSI
       (sage           "#7f9d83")
       (sage-bright    "#9cb89f")
       (sage-bg        "#121f15")
       (sage-bg-strong "#1d3322")
       (steel          "#7f95ab")
       (steel-bright   "#9db3c9")
       (steel-bg       "#111820")
       (cyan-ash       "#7ea3a3")
       (cyan-bright    "#9cc0c0")

       ;; Typography helpers
       (comment-slant  (if blood-theme-italic-comments 'italic 'normal))
       (head-width     (if blood-theme-condensed-headings 'condensed 'normal))
       (h1-height      (if blood-theme-scale-headings 1.3 1.0))
       (h2-height      (if blood-theme-scale-headings 1.15 1.0))
       (h3-height      (if blood-theme-scale-headings 1.05 1.0))
       (title-height   (if blood-theme-scale-headings 1.4 1.0))
       (font-attrs     (append
                        (when blood-theme-font-family (list :family blood-theme-font-family))
                        (when blood-theme-font-height (list :height blood-theme-font-height))))
       (family-attrs   (when blood-theme-font-family (list :family blood-theme-font-family))))

  (custom-theme-set-faces
   'blood

   ;; ------------------------------------------------------------------------
   ;; Core UI & Typography
   ;; ------------------------------------------------------------------------
   `(default ((,class (,@font-attrs :background ,bg-ground :foreground ,fg-main))))
   `(fixed-pitch ((,class (,@family-attrs))))
   `(fixed-pitch-serif ((,class (,@family-attrs))))
   `(variable-pitch ((,class (,@family-attrs))))
   `(cursor ((,class (:background ,red-blood :foreground ,bg-ground))))
   `(bold ((,class (:weight bold))))
   `(italic ((,class (:slant italic))))
   `(bold-italic ((,class (:weight bold :slant italic))))
   `(underline ((,class (:underline (:color ,border-active)))))
   `(shadow ((,class (:foreground ,fg-dim))))
   `(fringe ((,class (:background ,bg-ground :foreground ,fg-faint))))
   `(hl-line ((,class (:background ,bg-hl :extend t))))
   `(region ((,class (:background ,red-blood :foreground ,fg-peak :extend t))))
   `(secondary-selection ((,class (:background ,red-bg :foreground ,fg-head :extend t))))
   `(highlight ((,class (:background ,bg-elevated :foreground ,fg-peak))))
   `(vertical-border ((,class (:foreground ,border-hair))))
   `(window-divider ((,class (:foreground ,border-hair))))
   `(window-divider-first-pixel ((,class (:foreground ,border-hair))))
   `(window-divider-last-pixel ((,class (:foreground ,border-hair))))
   `(internal-border ((,class (:background ,border-rule))))
   `(child-frame-border ((,class (:background ,border-rule))))
   `(scroll-bar ((,class (:background ,bg-ground :foreground ,border-rule))))
   `(tooltip ((,class (:background ,bg-panel :foreground ,fg-code :box (:line-width 1 :color ,border-rule)))))

   ;; Line numbers
   `(line-number ((,class (:background ,bg-ground :foreground ,fg-ghost))))
   `(line-number-current-line ((,class (:background ,bg-ground :foreground ,red-blood :weight medium))))

   ;; Minibuffer, links, buttons, status
   `(minibuffer-prompt ((,class (:foreground ,red-blood :weight medium))))
   `(link ((,class (:foreground ,red-bright :underline (:color ,border-active)))))
   `(link-visited ((,class (:foreground ,rose-dust :underline (:color ,border-strong)))))
   `(button ((,class (:foreground ,fg-head :underline (:color ,red-blood)))))
   `(custom-button ((,class (:background ,bg-elevated :foreground ,fg-head :box (:line-width 1 :color ,border-strong)))))
   `(custom-button-mouse ((,class (:background ,red-blood :foreground ,bg-ground :box (:line-width 1 :color ,red-blood)))))
   `(custom-button-pressed ((,class (:background ,red-press :foreground ,fg-peak :box (:line-width 1 :color ,red-dark)))))
   `(success ((,class (:foreground ,sage :weight medium))))
   `(warning ((,class (:foreground ,sand :weight medium))))
   `(error ((,class (:foreground ,red-hot :weight bold))))
   `(escape-glyph ((,class (:foreground ,red-bright))))
   `(homoglyph ((,class (:foreground ,sand))))
   `(nobreak-space ((,class (:foreground ,border-active :underline t))))
   `(trailing-whitespace ((,class (:background ,red-bg-strong))))
   `(widget-field ((,class (:background ,bg-panel :foreground ,fg-code :box (:line-width 1 :color ,border-rule)))))

   ;; Mode-line, header-line, tabs
   `(mode-line ((,class (:background ,bg-hl :foreground ,fg-main
                         :box (:line-width (1 . 4) :color ,border-hair)))))
   `(mode-line-active ((,class (:inherit mode-line))))
   `(mode-line-inactive ((,class (:background ,bg-subtle :foreground ,fg-dim
                                  :box (:line-width (1 . 4) :color ,bg-panel)))))
   `(mode-line-buffer-id ((,class (:foreground ,fg-peak :weight bold))))
   `(mode-line-emphasis ((,class (:foreground ,red-blood :weight bold))))
   `(mode-line-highlight ((,class (:background ,red-blood :foreground ,bg-ground :weight bold))))
   `(header-line ((,class (:background ,bg-ground :foreground ,fg-muted
                           :underline (:color ,border-hair)))))
   `(tab-bar ((,class (:background ,bg-ground :foreground ,fg-dim :underline (:color ,border-hair)))))
   `(tab-bar-tab ((,class (:background ,bg-ground :foreground ,fg-peak :weight medium
                           :underline (:color ,red-blood)))))
   `(tab-bar-tab-inactive ((,class (:background ,bg-ground :foreground ,fg-dim))))
   `(tab-line ((,class (:background ,bg-ground :foreground ,fg-dim))))
   `(tab-line-tab ((,class (:background ,bg-ground :foreground ,fg-dim))))
   `(tab-line-tab-current ((,class (:background ,bg-hl :foreground ,fg-peak :weight medium
                                    :underline (:color ,red-blood)))))
   `(tab-line-tab-inactive ((,class (:background ,bg-ground :foreground ,fg-dim))))

   ;; Search, match, parens (exact .bs-stamp & .nb-mark aesthetic)
   `(isearch ((,class (:background ,red-blood :foreground ,bg-ground :weight bold))))
   `(isearch-fail ((,class (:background ,red-bg-strong :foreground ,red-glow :weight bold))))
   `(lazy-highlight ((,class (:background ,red-bg :foreground ,fg-head))))
   `(match ((,class (:background ,red-bg :foreground ,fg-peak :weight medium))))
   `(query-replace ((,class (:inherit isearch))))
   `(show-paren-match ((,class (:background ,red-bg :foreground ,red-hot :weight bold))))
   `(show-paren-mismatch ((,class (:background ,red-blood :foreground ,fg-peak :weight bold))))
   `(show-paren-match-expression ((,class (:background ,bg-elevated))))

   ;; Built-in completions
   `(completions-common-part ((,class (:foreground ,red-bright :weight bold))))
   `(completions-first-difference ((,class (:foreground ,fg-peak :weight medium))))
   `(completions-annotations ((,class (:foreground ,fg-dim :slant ,comment-slant))))
   `(completions-highlight ((,class (:background ,bg-elevated :foreground ,fg-peak :extend t))))

   ;; ------------------------------------------------------------------------
   ;; Syntax Highlighting — Exact .blood-sheet .tk-* Token System
   ;; ------------------------------------------------------------------------
   `(font-lock-keyword-face ((,class (:foreground ,red-blood))))
   `(font-lock-builtin-face ((,class (:foreground ,red-mid))))
   `(font-lock-type-face ((,class (:foreground ,stone))))
   `(font-lock-function-name-face ((,class (:foreground ,fg-peak :weight medium))))
   `(font-lock-function-call-face ((,class (:foreground ,fg-peak))))
   `(font-lock-preprocessor-face ((,class (:foreground ,fg-head))))
   `(font-lock-string-face ((,class (:foreground ,sand))))
   `(font-lock-number-face ((,class (:foreground ,sand))))
   `(font-lock-constant-face ((,class (:foreground ,sand-bright))))
   `(font-lock-escape-face ((,class (:foreground ,red-bright :weight medium))))
   `(font-lock-regexp-face ((,class (:foreground ,sand-gold))))
   `(font-lock-regexp-grouping-backslash ((,class (:foreground ,red-bright :weight bold))))
   `(font-lock-regexp-grouping-construct ((,class (:foreground ,red-blood :weight bold))))
   `(font-lock-variable-name-face ((,class (:foreground ,fg-code))))
   `(font-lock-variable-use-face ((,class (:foreground ,fg-main))))
   `(font-lock-property-name-face ((,class (:foreground ,fg-prose))))
   `(font-lock-property-use-face ((,class (:foreground ,fg-prose))))
   `(font-lock-comment-face ((,class (:foreground ,fg-dim :slant ,comment-slant))))
   `(font-lock-comment-delimiter-face ((,class (:foreground ,fg-faint :slant ,comment-slant))))
   `(font-lock-doc-face ((,class (:foreground ,fg-muted :slant ,comment-slant))))
   `(font-lock-doc-markup-face ((,class (:foreground ,stone :slant ,comment-slant))))
   `(font-lock-punctuation-face ((,class (:foreground ,fg-dim))))
   `(font-lock-bracket-face ((,class (:foreground ,fg-dim))))
   `(font-lock-delimiter-face ((,class (:foreground ,fg-dim))))
   `(font-lock-misc-punctuation-face ((,class (:foreground ,fg-dim))))
   `(font-lock-operator-face ((,class (:foreground ,fg-muted))))
   `(font-lock-negation-char-face ((,class (:foreground ,red-bright :weight bold))))
   `(font-lock-warning-face ((,class (:foreground ,red-hot :weight bold))))

   ;; ------------------------------------------------------------------------
   ;; Rainbow Delimiters & Indentation Guides
   ;; ------------------------------------------------------------------------
   `(rainbow-delimiters-depth-1-face ((,class (:foreground ,fg-dim))))
   `(rainbow-delimiters-depth-2-face ((,class (:foreground ,stone))))
   `(rainbow-delimiters-depth-3-face ((,class (:foreground ,sand))))
   `(rainbow-delimiters-depth-4-face ((,class (:foreground ,red-blood))))
   `(rainbow-delimiters-depth-5-face ((,class (:foreground ,rose-dust))))
   `(rainbow-delimiters-depth-6-face ((,class (:foreground ,fg-muted))))
   `(rainbow-delimiters-depth-7-face ((,class (:foreground ,sand-bright))))
   `(rainbow-delimiters-depth-8-face ((,class (:foreground ,red-bright))))
   `(rainbow-delimiters-depth-9-face ((,class (:foreground ,fg-prose))))
   `(rainbow-delimiters-unmatched-face ((,class (:background ,red-blood :foreground ,bg-ground :weight bold))))
   `(rainbow-delimiters-mismatched-face ((,class (:background ,red-blood :foreground ,bg-ground :weight bold))))
   `(highlight-indentation-face ((,class (:background ,bg-subtle))))
   `(highlight-indentation-current-column-face ((,class (:background ,bg-elevated))))

   ;; ------------------------------------------------------------------------
   ;; Vertico, Orderless, Marginalia, Consult, Corfu
   ;; ------------------------------------------------------------------------
   `(vertico-current ((,class (:background ,bg-elevated :foreground ,fg-peak :extend t))))
   `(vertico-group-title ((,class (:foreground ,fg-dim :weight medium :width ,head-width))))
   `(vertico-group-separator ((,class (:foreground ,border-rule :strike-through t))))
   `(vertico-multiline ((,class (:foreground ,fg-muted))))

   `(orderless-match-face-0 ((,class (:foreground ,red-bright :weight bold))))
   `(orderless-match-face-1 ((,class (:foreground ,sand :weight bold))))
   `(orderless-match-face-2 ((,class (:foreground ,fg-peak :underline (:color ,red-blood)))))
   `(orderless-match-face-3 ((,class (:foreground ,rose-dust :weight bold))))

   `(marginalia-documentation ((,class (:foreground ,fg-muted :slant ,comment-slant))))
   `(marginalia-file-name ((,class (:foreground ,fg-prose))))
   `(marginalia-key ((,class (:foreground ,red-blood :weight medium))))
   `(marginalia-mode ((,class (:foreground ,stone))))
   `(marginalia-date ((,class (:foreground ,fg-dim))))
   `(marginalia-size ((,class (:foreground ,sand))))
   `(marginalia-number ((,class (:foreground ,sand))))
   `(marginalia-type ((,class (:foreground ,stone))))
   `(marginalia-value ((,class (:foreground ,fg-muted))))

   `(consult-file ((,class (:foreground ,fg-code))))
   `(consult-line-number ((,class (:foreground ,fg-dim))))
   `(consult-line-number-prefix ((,class (:foreground ,fg-faint))))
   `(consult-line-number-wrapped ((,class (:foreground ,red-blood))))
   `(consult-preview-line ((,class (:background ,bg-elevated :extend t))))
   `(consult-preview-match ((,class (:background ,red-bg :foreground ,fg-peak :weight medium))))
   `(consult-highlight-match ((,class (:foreground ,red-bright :weight bold))))
   `(consult-separator ((,class (:foreground ,border-rule))))
   `(consult-bookmark ((,class (:foreground ,sand))))
   `(consult-buffer ((,class (:foreground ,fg-main))))
   `(consult-async-running ((,class (:foreground ,red-blood))))
   `(consult-async-finished ((,class (:foreground ,sage))))
   `(consult-async-failed ((,class (:foreground ,red-hot :weight bold))))

   `(corfu-default ((,class (:background ,bg-panel :foreground ,fg-main))))
   `(corfu-current ((,class (:background ,red-bg :foreground ,fg-peak :weight medium))))
   `(corfu-bar ((,class (:background ,red-blood))))
   `(corfu-border ((,class (:background ,border-rule))))
   `(corfu-annotations ((,class (:foreground ,fg-muted :slant ,comment-slant))))
   `(corfu-deprecated ((,class (:foreground ,fg-dim :strike-through t))))
   `(corfu-popupinfo ((,class (:background ,bg-hl :foreground ,fg-prose))))

   ;; ------------------------------------------------------------------------
   ;; Evil, Flash, Ace-Window, Which-Key, Mini-Echo
   ;; ------------------------------------------------------------------------
   `(evil-ex-info ((,class (:foreground ,red-hot :slant ,comment-slant))))
   `(evil-ex-search ((,class (:inherit isearch))))
   `(evil-ex-lazy-highlight ((,class (:inherit lazy-highlight))))
   `(evil-ex-substitute-matches ((,class (:background ,red-bg :foreground ,fg-head :strike-through t))))
   `(evil-ex-substitute-replacement ((,class (:background ,red-blood :foreground ,bg-ground :weight bold))))
   `(evil-multiedit-face ((,class (:background ,red-bg-strong :foreground ,fg-peak))))
   `(evil-multiedit-insert-face ((,class (:background ,red-blood :foreground ,bg-ground :weight bold))))

   `(flash-label ((,class (:background ,red-blood :foreground ,bg-ground :weight bold))))
   `(flash-match ((,class (:background ,red-bg :foreground ,fg-peak))))
   `(flash-current ((,class (:background ,red-bright :foreground ,bg-ground :weight bold))))
   `(flash-backdrop ((,class (:foreground ,fg-faint))))
   `(flash-prompt ((,class (:foreground ,red-blood :weight bold))))

   `(aw-leading-char-face ((,class (:background ,red-blood :foreground ,bg-ground :weight bold :height 1.4))))
   `(aw-background-face ((,class (:foreground ,fg-ghost))))
   `(aw-mode-line-face ((,class (:foreground ,red-blood :weight bold))))

   `(which-key-key-face ((,class (:foreground ,red-blood :weight bold))))
   `(which-key-separator-face ((,class (:foreground ,fg-faint))))
   `(which-key-command-description-face ((,class (:foreground ,fg-main))))
   `(which-key-group-description-face ((,class (:foreground ,fg-peak :weight medium))))
   `(which-key-special-key-face ((,class (:foreground ,sand :weight bold))))
   `(which-key-local-map-description-face ((,class (:foreground ,stone))))

   `(mini-echo-green ((,class (:foreground ,sage))))
   `(mini-echo-yellow ((,class (:foreground ,sand))))
   `(mini-echo-red ((,class (:foreground ,red-blood :weight medium))))
   `(mini-echo-blue ((,class (:foreground ,steel))))
   `(mini-echo-cyan ((,class (:foreground ,cyan-ash))))
   `(mini-echo-magenta ((,class (:foreground ,rose-dust))))
   `(mini-echo-gray ((,class (:foreground ,fg-dim))))
   `(mini-echo-major-mode ((,class (:foreground ,stone))))
   `(mini-echo-buffer-name ((,class (:foreground ,fg-peak :weight medium))))
   `(mini-echo-project ((,class (:foreground ,red-blood :weight medium))))

   ;; ------------------------------------------------------------------------
   ;; Eglot, Flymake, Sideline, Eldoc, Compilation
   ;; ------------------------------------------------------------------------
   `(eglot-highlight-symbol-face ((,class (:background ,red-bg :foreground ,fg-peak))))
   `(eglot-inlay-hint-face ((,class (:foreground ,fg-faint :slant ,comment-slant :height 0.92))))
   `(eglot-type-hint-face ((,class (:foreground ,fg-faint :slant ,comment-slant :height 0.92))))
   `(eglot-parameter-hint-face ((,class (:foreground ,fg-faint :slant ,comment-slant :height 0.92))))
   `(eglot-diagnostic-tag-unnecessary-face ((,class (:foreground ,fg-dim :underline (:style wave :color ,fg-faint)))))
   `(eglot-diagnostic-tag-deprecated-face ((,class (:foreground ,fg-dim :strike-through t))))

   `(flymake-error ((,class (:underline (:style wave :color ,red-hot)))))
   `(flymake-warning ((,class (:underline (:style wave :color ,sand)))))
   `(flymake-note ((,class (:underline (:style wave :color ,stone)))))
   `(flymake-error-echo ((,class (:foreground ,red-hot :weight medium))))
   `(flymake-warning-echo ((,class (:foreground ,sand))))
   `(flymake-note-echo ((,class (:foreground ,stone))))

   `(sideline-default ((,class (:foreground ,fg-dim :slant ,comment-slant))))
   `(sideline-flymake-error ((,class (:foreground ,red-hot :background ,red-bg-subtle :slant ,comment-slant))))
   `(sideline-flymake-warning ((,class (:foreground ,sand :background ,sand-bg :slant ,comment-slant))))
   `(sideline-flymake-success ((,class (:foreground ,sage :background ,sage-bg :slant ,comment-slant))))

   `(help-argument-name ((,class (:foreground ,red-bright :weight bold :underline (:color ,red-blood)))))
   `(help-key-binding ((,class (:background ,bg-elevated :foreground ,fg-peak :box (:line-width -1 :color ,border-rule)))))

   `(compilation-info ((,class (:foreground ,sage))))
   `(compilation-warning ((,class (:foreground ,sand :weight medium))))
   `(compilation-error ((,class (:foreground ,red-hot :weight bold))))
   `(compilation-line-number ((,class (:foreground ,stone))))
   `(compilation-column-number ((,class (:foreground ,fg-dim))))
   `(compilation-mode-line-exit ((,class (:foreground ,sage :weight bold))))
   `(compilation-mode-line-fail ((,class (:foreground ,red-blood :weight bold))))
   `(compilation-mode-line-run ((,class (:foreground ,sand :weight bold))))
   `(rustic-compilation-error ((,class (:foreground ,red-hot :weight bold))))
   `(rustic-compilation-warning ((,class (:foreground ,sand))))
   `(rustic-compilation-info ((,class (:foreground ,stone))))
   `(rustic-compilation-line ((,class (:foreground ,fg-muted))))
   `(rustic-compilation-column ((,class (:foreground ,fg-dim))))

   ;; ------------------------------------------------------------------------
   ;; Diff, Magit, Transient
   ;; ------------------------------------------------------------------------
   `(diff-added ((,class (:background ,sage-bg :foreground ,sage-bright :extend t))))
   `(diff-removed ((,class (:background ,red-bg-subtle :foreground ,red-wake :extend t))))
   `(diff-changed ((,class (:background ,sand-bg :foreground ,sand-bright :extend t))))
   `(diff-refine-added ((,class (:background ,sage-bg-strong :foreground ,fg-peak :weight medium))))
   `(diff-refine-removed ((,class (:background ,red-bg-strong :foreground ,fg-peak :weight medium))))
   `(diff-refine-changed ((,class (:background ,sand-bg-strong :foreground ,fg-peak :weight medium))))
   `(diff-header ((,class (:background ,bg-panel :foreground ,fg-muted :extend t))))
   `(diff-file-header ((,class (:background ,bg-elevated :foreground ,fg-peak :weight bold :extend t))))
   `(diff-hunk-header ((,class (:background ,bg-hl :foreground ,stone :extend t))))
   `(diff-indicator-added ((,class (:foreground ,sage :weight bold))))
   `(diff-indicator-removed ((,class (:foreground ,red-blood :weight bold))))
   `(diff-indicator-changed ((,class (:foreground ,sand :weight bold))))
   `(diff-context ((,class (:foreground ,fg-dim))))

   `(ediff-current-diff-A ((,class (:background ,red-bg-subtle :extend t))))
   `(ediff-current-diff-B ((,class (:background ,sage-bg :extend t))))
   `(ediff-current-diff-C ((,class (:background ,sand-bg :extend t))))
   `(ediff-current-diff-Ancestor ((,class (:background ,steel-bg :extend t))))
   `(ediff-fine-diff-A ((,class (:background ,red-bg-strong :foreground ,fg-peak))))
   `(ediff-fine-diff-B ((,class (:background ,sage-bg-strong :foreground ,fg-peak))))
   `(ediff-fine-diff-C ((,class (:background ,sand-bg-strong :foreground ,fg-peak))))
   `(ediff-even-diff-A ((,class (:background ,bg-hl :extend t))))
   `(ediff-even-diff-B ((,class (:background ,bg-hl :extend t))))
   `(ediff-odd-diff-A ((,class (:background ,bg-panel :extend t))))
   `(ediff-odd-diff-B ((,class (:background ,bg-panel :extend t))))

   `(smerge-upper ((,class (:background ,red-bg-subtle :extend t))))
   `(smerge-lower ((,class (:background ,sage-bg :extend t))))
   `(smerge-base ((,class (:background ,steel-bg :extend t))))
   `(smerge-markers ((,class (:background ,bg-elevated :foreground ,fg-muted :weight medium :extend t))))
   `(smerge-refined-removed ((,class (:background ,red-bg-strong :foreground ,fg-peak))))
   `(smerge-refined-added ((,class (:background ,sage-bg-strong :foreground ,fg-peak))))

   `(magit-section-heading ((,class (:foreground ,fg-peak :weight medium :width ,head-width))))
   `(magit-section-highlight ((,class (:background ,bg-hl :extend t))))
   `(magit-section-heading-selection ((,class (:foreground ,red-bright :weight bold))))
   `(magit-branch-local ((,class (:foreground ,fg-peak :weight medium))))
   `(magit-branch-current ((,class (:foreground ,red-blood :weight bold :box (:line-width -1 :color ,red-blood)))))
   `(magit-branch-remote ((,class (:foreground ,stone))))
   `(magit-branch-remote-head ((,class (:foreground ,stone :box (:line-width -1 :color ,stone)))))
   `(magit-tag ((,class (:foreground ,sand :weight medium))))
   `(magit-hash ((,class (:foreground ,fg-dim))))
   `(magit-head ((,class (:foreground ,red-blood :weight bold))))
   `(magit-filename ((,class (:foreground ,fg-code))))
   `(magit-diff-file-heading ((,class (:foreground ,fg-head :weight medium :extend t))))
   `(magit-diff-file-heading-highlight ((,class (:background ,bg-elevated :foreground ,fg-peak :weight bold :extend t))))
   `(magit-diff-file-heading-selection ((,class (:background ,red-bg :foreground ,fg-peak :weight bold :extend t))))
   `(magit-diff-hunk-heading ((,class (:background ,bg-panel :foreground ,fg-muted :extend t))))
   `(magit-diff-hunk-heading-highlight ((,class (:background ,bg-pill :foreground ,fg-head :extend t))))
   `(magit-diff-hunk-heading-selection ((,class (:background ,red-bg :foreground ,fg-peak :extend t))))
   `(magit-diff-lines-heading ((,class (:background ,red-blood :foreground ,bg-ground :weight bold :extend t))))
   `(magit-diff-added ((,class (:background ,sage-bg :foreground ,sage :extend t))))
   `(magit-diff-added-highlight ((,class (:background ,sage-bg-strong :foreground ,sage-bright :extend t))))
   `(magit-diff-removed ((,class (:background ,red-bg-subtle :foreground ,red-mid :extend t))))
   `(magit-diff-removed-highlight ((,class (:background ,red-bg :foreground ,red-glow :extend t))))
   `(magit-diff-context ((,class (:foreground ,fg-dim :extend t))))
   `(magit-diff-context-highlight ((,class (:background ,bg-subtle :foreground ,fg-muted :extend t))))
   `(magit-diffstat-added ((,class (:foreground ,sage))))
   `(magit-diffstat-removed ((,class (:foreground ,red-blood))))
   `(magit-log-author ((,class (:foreground ,stone))))
   `(magit-log-date ((,class (:foreground ,fg-dim))))
   `(magit-log-graph ((,class (:foreground ,fg-faint))))
   `(magit-bisect-good ((,class (:foreground ,sage))))
   `(magit-bisect-bad ((,class (:foreground ,red-blood))))
   `(magit-bisect-skip ((,class (:foreground ,sand))))
   `(magit-blame-heading ((,class (:background ,bg-panel :foreground ,fg-muted))))
   `(magit-blame-highlight ((,class (:background ,bg-elevated :foreground ,fg-head))))
   `(magit-process-ok ((,class (:foreground ,sage :weight medium))))
   `(magit-process-ng ((,class (:foreground ,red-hot :weight bold))))
   `(magit-signature-good ((,class (:foreground ,sage))))
   `(magit-signature-bad ((,class (:foreground ,red-hot :weight bold))))
   `(magit-signature-untrusted ((,class (:foreground ,sand))))

   `(transient-heading ((,class (:foreground ,fg-peak :weight medium :width ,head-width))))
   `(transient-key ((,class (:foreground ,red-blood :weight bold))))
   `(transient-key-exit ((,class (:foreground ,red-bright :weight bold))))
   `(transient-key-stay ((,class (:foreground ,sand :weight bold))))
   `(transient-key-return ((,class (:foreground ,stone :weight bold))))
   `(transient-value ((,class (:foreground ,sand))))
   `(transient-argument ((,class (:foreground ,red-bright :weight medium))))
   `(transient-inactive-argument ((,class (:foreground ,fg-dim))))
   `(transient-inactive-value ((,class (:foreground ,fg-dim))))
   `(transient-disabled-suffix ((,class (:background ,bg-panel :foreground ,fg-faint))))
   `(transient-unreachable ((,class (:foreground ,fg-ghost))))
   `(transient-separator ((,class (:background ,border-hair))))

   ;; ------------------------------------------------------------------------
   ;; Outline, Org, Org-Agenda, Org-Roam, Markdown
   ;; ------------------------------------------------------------------------
   `(outline-1 ((,class (:foreground ,fg-head :weight medium :width ,head-width :height ,h1-height))))
   `(outline-2 ((,class (:foreground ,fg-main :weight medium :width ,head-width :height ,h2-height))))
   `(outline-3 ((,class (:foreground ,sand :weight medium :height ,h3-height))))
   `(outline-4 ((,class (:foreground ,stone :weight medium))))
   `(outline-5 ((,class (:foreground ,rose-dust))))
   `(outline-6 ((,class (:foreground ,fg-muted))))
   `(outline-7 ((,class (:foreground ,red-mid))))
   `(outline-8 ((,class (:foreground ,fg-dim))))

   `(org-document-title ((,class (:foreground ,fg-peak :weight bold :width ,head-width :height ,title-height))))
   `(org-document-info ((,class (:foreground ,fg-muted))))
   `(org-document-info-keyword ((,class (:foreground ,fg-dim))))
   `(org-meta-line ((,class (:foreground ,fg-faint :slant ,comment-slant))))
   `(org-level-1 ((,class (:inherit outline-1))))
   `(org-level-2 ((,class (:inherit outline-2))))
   `(org-level-3 ((,class (:inherit outline-3))))
   `(org-level-4 ((,class (:inherit outline-4))))
   `(org-level-5 ((,class (:inherit outline-5))))
   `(org-level-6 ((,class (:inherit outline-6))))
   `(org-level-7 ((,class (:inherit outline-7))))
   `(org-level-8 ((,class (:inherit outline-8))))
   `(org-todo ((,class (:foreground ,red-bright :weight bold))))
   `(org-done ((,class (:foreground ,fg-dim :weight medium))))
   `(org-headline-done ((,class (:foreground ,fg-dim))))
   `(org-priority ((,class (:foreground ,red-blood :weight bold))))
   `(org-tag ((,class (:foreground ,fg-muted :weight normal))))
   `(org-date ((,class (:foreground ,stone :underline (:color ,border-strong)))))
   `(org-scheduled ((,class (:foreground ,fg-prose))))
   `(org-scheduled-today ((,class (:foreground ,fg-peak :weight medium))))
   `(org-scheduled-previously ((,class (:foreground ,sand))))
   `(org-upcoming-deadline ((,class (:foreground ,red-bright :weight medium))))
   `(org-upcoming-distant-deadline ((,class (:foreground ,sand))))
   `(org-warning ((,class (:foreground ,red-hot :weight bold))))
   `(org-special-keyword ((,class (:foreground ,fg-dim))))
   `(org-drawer ((,class (:foreground ,fg-faint))))
   `(org-property-value ((,class (:foreground ,fg-muted))))
   `(org-block ((,class (:background ,bg-subtle :foreground ,fg-code :extend t))))
   `(org-block-begin-line ((,class (:background ,bg-subtle :foreground ,fg-faint :slant ,comment-slant :extend t))))
   `(org-block-end-line ((,class (:background ,bg-subtle :foreground ,fg-faint :slant ,comment-slant :extend t))))
   `(org-code ((,class (:background ,bg-panel :foreground ,fg-code))))
   `(org-verbatim ((,class (:background ,bg-panel :foreground ,sand))))
   `(org-quote ((,class (:background ,bg-subtle :foreground ,fg-prose :slant italic :extend t))))
   `(org-table ((,class (:foreground ,fg-prose))))
   `(org-table-header ((,class (:foreground ,fg-dim :weight medium))))
   `(org-link ((,class (:foreground ,red-blood :underline (:color ,border-active)))))
   `(org-ellipsis ((,class (:foreground ,red-blood :underline nil))))
   `(org-checkbox ((,class (:foreground ,red-blood :weight bold))))
   `(org-checkbox-statistics-todo ((,class (:foreground ,sand))))
   `(org-checkbox-statistics-done ((,class (:foreground ,fg-dim))))
   `(org-hide ((,class (:foreground ,bg-ground))))
   `(org-formula ((,class (:foreground ,sand))))
   `(org-footnote ((,class (:foreground ,fg-muted :slant italic))))
   `(org-archived ((,class (:foreground ,fg-faint))))
   `(org-agenda-structure ((,class (:foreground ,fg-head :weight medium :width ,head-width :height ,h2-height))))
   `(org-agenda-date ((,class (:foreground ,fg-main :weight medium))))
   `(org-agenda-date-today ((,class (:foreground ,red-blood :weight bold :underline (:color ,red-blood)))))
   `(org-agenda-date-weekend ((,class (:foreground ,fg-muted))))
   `(org-agenda-current-time ((,class (:foreground ,red-bright :weight bold))))
   `(org-agenda-dimmed-todo-face ((,class (:foreground ,fg-dim))))
   `(org-agenda-done ((,class (:foreground ,fg-dim))))
   `(org-agenda-clocking ((,class (:background ,red-bg :foreground ,fg-peak))))
   `(org-time-grid ((,class (:foreground ,fg-ghost))))
   `(org-roam-title ((,class (:foreground ,fg-peak :weight medium))))
   `(org-roam-olp ((,class (:foreground ,fg-dim))))
   `(org-roam-header-line ((,class (:foreground ,red-blood :weight medium :width ,head-width))))

   `(markdown-header-face-1 ((,class (:inherit outline-1))))
   `(markdown-header-face-2 ((,class (:inherit outline-2))))
   `(markdown-header-face-3 ((,class (:inherit outline-3))))
   `(markdown-header-face-4 ((,class (:inherit outline-4))))
   `(markdown-header-face-5 ((,class (:inherit outline-5))))
   `(markdown-header-face-6 ((,class (:inherit outline-6))))
   `(markdown-code-face ((,class (:background ,bg-subtle :foreground ,fg-code :extend t))))
   `(markdown-inline-code-face ((,class (:background ,bg-panel :foreground ,fg-code))))
   `(markdown-pre-face ((,class (:foreground ,fg-code))))
   `(markdown-link-face ((,class (:foreground ,red-blood))))
   `(markdown-url-face ((,class (:foreground ,fg-muted :underline (:color ,border-strong)))))
   `(markdown-blockquote-face ((,class (:foreground ,fg-muted :slant italic))))
   `(markdown-bold-face ((,class (:foreground ,fg-head :weight bold))))
   `(markdown-italic-face ((,class (:foreground ,fg-prose :slant italic))))
   `(markdown-list-face ((,class (:foreground ,red-blood))))
   `(markdown-markup-face ((,class (:foreground ,fg-faint))))

   ;; ------------------------------------------------------------------------
   ;; Dired, Helpful, Info, Grep, Xref, Snippets, Markup
   ;; ------------------------------------------------------------------------
   `(dired-directory ((,class (:foreground ,fg-peak :weight bold))))
   `(dired-symlink ((,class (:foreground ,stone :slant italic))))
   `(dired-broken-symlink ((,class (:background ,red-blood :foreground ,bg-ground :weight bold))))
   `(dired-flagged ((,class (:background ,red-bg :foreground ,red-hot :weight bold))))
   `(dired-marked ((,class (:background ,sand-bg :foreground ,sand-bright :weight bold))))
   `(dired-header ((,class (:foreground ,red-blood :weight medium :width ,head-width))))
   `(dired-ignored ((,class (:foreground ,fg-faint))))
   `(dired-perm-write ((,class (:foreground ,sand))))
   `(dired-warning ((,class (:foreground ,red-hot :weight bold))))

   `(helpful-heading ((,class (:foreground ,fg-head :weight medium :width ,head-width :height ,h2-height))))

   `(info-title-1 ((,class (:inherit outline-1))))
   `(info-title-2 ((,class (:inherit outline-2))))
   `(info-title-3 ((,class (:inherit outline-3))))
   `(info-title-4 ((,class (:inherit outline-4))))
   `(info-menu-header ((,class (:foreground ,fg-head :weight medium))))
   `(info-node ((,class (:foreground ,red-blood :weight bold))))
   `(info-xref ((,class (:inherit link))))
   `(info-xref-visited ((,class (:inherit link-visited))))

   `(grep-match-face ((,class (:background ,red-blood :foreground ,bg-ground :weight bold))))
   `(grep-hit-face ((,class (:foreground ,red-blood :weight medium))))
   `(grep-context-face ((,class (:foreground ,fg-muted))))
   `(xref-file-header ((,class (:foreground ,fg-peak :weight bold))))
   `(xref-line-number ((,class (:foreground ,fg-dim))))
   `(xref-match ((,class (:background ,red-bg :foreground ,fg-peak :weight medium))))

   `(yas-field-highlight-face ((,class (:background ,red-bg :foreground ,fg-peak))))
   `(tempel-field ((,class (:background ,red-bg :foreground ,fg-peak))))
   `(tempel-form ((,class (:background ,sand-bg :foreground ,sand-bright))))
   `(tempel-default ((,class (:background ,bg-elevated :foreground ,fg-prose))))

   `(nxml-element-local-name ((,class (:foreground ,red-blood))))
   `(nxml-attribute-local-name ((,class (:foreground ,stone))))
   `(nxml-attribute-value ((,class (:foreground ,sand))))
   `(nxml-tag-delimiter ((,class (:foreground ,fg-dim))))
   `(sgml-namespace ((,class (:foreground ,stone))))

   ;; Whitespace-mode
   `(whitespace-space ((,class (:foreground ,bg-bar))))
   `(whitespace-tab ((,class (:foreground ,bg-bar))))
   `(whitespace-newline ((,class (:foreground ,bg-bar))))
   `(whitespace-trailing ((,class (:background ,red-bg-strong))))
   `(whitespace-line ((,class (:background ,red-bg-subtle :foreground ,red-wake))))

   ;; ------------------------------------------------------------------------
   ;; ANSI / VTerm / Term 16-Color Editorial Palette
   ;; ------------------------------------------------------------------------
   `(ansi-color-black ((,class (:foreground ,bg-elevated :background ,bg-elevated))))
   `(ansi-color-red ((,class (:foreground ,red-blood :background ,red-blood))))
   `(ansi-color-green ((,class (:foreground ,sage :background ,sage))))
   `(ansi-color-yellow ((,class (:foreground ,sand :background ,sand))))
   `(ansi-color-blue ((,class (:foreground ,steel :background ,steel))))
   `(ansi-color-magenta ((,class (:foreground ,rose-dust :background ,rose-dust))))
   `(ansi-color-cyan ((,class (:foreground ,cyan-ash :background ,cyan-ash))))
   `(ansi-color-white ((,class (:foreground ,fg-main :background ,fg-main))))
   `(ansi-color-bright-black ((,class (:foreground ,fg-dim :background ,fg-dim))))
   `(ansi-color-bright-red ((,class (:foreground ,red-bright :background ,red-bright))))
   `(ansi-color-bright-green ((,class (:foreground ,sage-bright :background ,sage-bright))))
   `(ansi-color-bright-yellow ((,class (:foreground ,sand-bright :background ,sand-bright))))
   `(ansi-color-bright-blue ((,class (:foreground ,steel-bright :background ,steel-bright))))
   `(ansi-color-bright-magenta ((,class (:foreground ,red-glow :background ,red-glow))))
   `(ansi-color-bright-cyan ((,class (:foreground ,cyan-bright :background ,cyan-bright))))
   `(ansi-color-bright-white ((,class (:foreground ,fg-peak :background ,fg-peak))))

   `(vterm-color-black ((,class (:foreground ,bg-elevated :background ,fg-dim))))
   `(vterm-color-red ((,class (:foreground ,red-blood :background ,red-bright))))
   `(vterm-color-green ((,class (:foreground ,sage :background ,sage-bright))))
   `(vterm-color-yellow ((,class (:foreground ,sand :background ,sand-bright))))
   `(vterm-color-blue ((,class (:foreground ,steel :background ,steel-bright))))
   `(vterm-color-magenta ((,class (:foreground ,rose-dust :background ,red-glow))))
   `(vterm-color-cyan ((,class (:foreground ,cyan-ash :background ,cyan-bright))))
   `(vterm-color-white ((,class (:foreground ,fg-main :background ,fg-peak))))

   `(term-color-black ((,class (:foreground ,bg-elevated :background ,bg-elevated))))
   `(term-color-red ((,class (:foreground ,red-blood :background ,red-blood))))
   `(term-color-green ((,class (:foreground ,sage :background ,sage))))
   `(term-color-yellow ((,class (:foreground ,sand :background ,sand))))
   `(term-color-blue ((,class (:foreground ,steel :background ,steel))))
   `(term-color-magenta ((,class (:foreground ,rose-dust :background ,rose-dust))))
   `(term-color-cyan ((,class (:foreground ,cyan-ash :background ,cyan-ash))))
   `(term-color-white ((,class (:foreground ,fg-main :background ,fg-main)))))

  (custom-theme-set-variables
   'blood
   `(ansi-color-names-vector
     [,bg-elevated ,red-blood ,sage ,sand ,steel ,rose-dust ,cyan-ash ,fg-main])))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'blood)
(provide 'blood-theme)

;;; blood-theme.el ends here
