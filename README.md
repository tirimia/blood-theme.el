# blood-theme.el

Dark editorial Emacs theme inspired by the `.blood-sheet` design system of [blood-lang.org/bgrep](https://blood-lang.org/bgrep), configured for **OpenMono Kinky**.

![theme preview](./assets/preview.png)

## Aesthetic & Palette

An austere, high-contrast monochrome ink palette on obsidian ground (`#0a0a0a`), punctuated by Blood crimson (`#dc1f3a`), warm stone (`#a8a195`), and parchment sand (`#d1bc8c`).

| Role | Hex | Usage |
| :--- | :--- | :--- |
| Ground (`--bs-ground`) | `#0a0a0a` | Primary background |
| Elevated surfaces | `#101010` – `#1f1f1f` | `hl-line`, `mode-line`, popups, Org blocks |
| Hairline rules (`--rule`) | `#1d1d1d`, `#262626` | Window dividers, mode-line & popup borders |
| Peak ink | `#ffffff`, `#f2f2f2` | Functions, attributes, active headings & tabs |
| Code ink | `#e2e2e2`, `#f0f0f0` | Default text, variables, identifiers |
| Muted / dim ink | `#8a8a8a`, `#686868` | Docstrings (italic), comments (italic), punctuation |
| Blood crimson (`--bs-red`) | `#dc1f3a` | Keywords, cursor, `region` bg, `isearch` stamp bg |
| Bright crimson | `#f23652`, `#ff4763` | Links, errors, active search & diagnostics |
| Deep burgundy | `#36171f`, `#4c1f2e` | `lazy-highlight`, `eglot` symbol highlight, `corfu-current` |
| Warm stone (`tk-t`) | `#a8a195` | Types, remote branches, dates |
| Parchment sand (`tk-s`, `tk-n`) | `#d1bc8c`, `#e8d5a8` | Strings, numbers, constants, warnings |
| Mineral sage / steel | `#7f9d83`, `#7f95ab` | Restrained semantic accents for diffs, Magit & ANSI |

## Font Setup

The theme targets **OpenMono Kinky** by default (`blood-theme-font-family`), including its `Condensed` weight for major headings (`blood-theme-condensed-headings`), mirroring `blood-lang.org/bgrep`.

1. Install the `OpenMono Kinky` font family (including Regular, Italic, Medium, Bold, and Condensed weights) on your system.
2. Load the theme — `default`, `fixed-pitch`, `fixed-pitch-serif`, and `variable-pitch` automatically inherit `OpenMono Kinky` while preserving your frame's font height.
3. Optionally configure `default-frame-alist` so newly created GUI frames also start with `OpenMono Kinky`:

```emacs-lisp
(add-to-list 'default-frame-alist
             '(font . "OpenMono Kinky:pixelsize=16:weight=regular:slant=normal:width=normal:scalable=true"))
```

## Installation

### Emacs 30+ (`use-package` with `:vc`)

```emacs-lisp
(use-package blood-theme
  :vc (:url "https://github.com/tirimia/blood-theme.el" :rev :newest)
  :init
  (setq blood-theme-font-height 160) ; optional, in 1/10 pt (nil preserves frame height)
  :config
  (load-theme 'blood t))
```

Set `blood-theme-font-height` (and any other `blood-theme-*` options) in `:init` so they take effect before the theme is loaded.

### Manual / Local Clone

Clone this repository and add it to `custom-theme-load-path`:

```emacs-lisp
(add-to-list 'custom-theme-load-path "/path/to/blood-theme.el")
(setq blood-theme-font-height 160) ; optional, set before loading
(load-theme 'blood t)
```

## Customization

Set any of these variables **before** loading the theme — for example in `use-package`'s `:init` block (or reload the theme with `(load-theme 'blood t)` after changing them):

| Variable | Default | Description |
| :--- | :--- | :--- |
| `blood-theme-font-family` | `"OpenMono Kinky"` | Font family applied to `default`, `fixed-pitch`, `fixed-pitch-serif`, and `variable-pitch`. Set to `nil` to leave your current font untouched. |
| `blood-theme-font-height` | `nil` | Optional height in tenths of a point (e.g. `150` or `160`). Set in `use-package`'s `:init` before loading; when `nil`, preserves the frame's existing font height. |
| `blood-theme-condensed-headings` | `t` | Use `:width condensed :weight medium` for major headings (`org`, `markdown`, `outline`, `info`, `helpful`, `magit`). |
| `blood-theme-italic-comments` | `t` | Render comments, docstrings, and annotations in italics. |
| `blood-theme-scale-headings` | `t` | Apply subtle editorial scaling to Org, Markdown, and Info headings (`1.3` for level 1 down to `1.0`). |

Example with `use-package`:

```emacs-lisp
(use-package blood-theme
  :vc (:url "https://github.com/tirimia/blood-theme.el" :rev :newest)
  :init
  (setq blood-theme-font-family "OpenMono Kinky"
        blood-theme-font-height 160
        blood-theme-condensed-headings t
        blood-theme-italic-comments t
        blood-theme-scale-headings t)
  :config
  (load-theme 'blood t))
```

## Supported Packages & Modes

Requires **Emacs 28.1+** with zero external dependencies. Covers:

- **Core & Tree-sitter**: Full `font-lock-*` faces including Emacs 29+/31 tree-sitter faces (`font-lock-number-face`, `font-lock-function-call-face`, `font-lock-operator-face`, `font-lock-property-*`, `font-lock-punctuation-*`, `font-lock-escape-face`), `mode-line`, `tab-bar`, `tab-line`, `window-divider`, `isearch`, `show-paren`, `whitespace-mode`.
- **Completion & Search**: `vertico`, `orderless`, `marginalia`, `consult`, `corfu`, built-in `completions-*`, `grep`, `xref`.
- **Editing & Navigation**: `evil`, `evil-multiedit`, `flash`, `ace-window`, `which-key`, `mini-echo`, `rainbow-delimiters`, `highlight-indentation`, `yasnippet`, `tempel`.
- **LSP & Diagnostics**: `eglot`, `flymake`, `sideline-flymake`, `compilation`, `rustic`.
- **Git & Diffs**: `magit`, `transient`, `diff`, `ediff`, `smerge`.
- **Notes & Docs**: `org`, `org-agenda`, `org-roam`, `markdown-mode`, `outline`, `info`, `helpful`, `dired`.
- **Terminals**: `ansi-color`, `vterm`, `term`.

## License

GNU General Public License v3.0. See [LICENSE](LICENSE).
