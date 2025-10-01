(require 'org)
(require 'ox-html)
(require 'ox-publish)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; Install and configure citeproc for CSL processing
(message "=== Installing citeproc ===")
(unless (package-installed-p 'citeproc)
  (message "citeproc not installed, installing...")
  (package-refresh-contents)
  (package-install 'citeproc)
  (message "citeproc installation completed")
) (message "citeproc already installed")

(message "=== Loading citeproc ===")
(require 'citeproc)
(message "citeproc loaded successfully")

;; Configure CSL for citation export with absolute paths
(defvar cwd (getenv "PWD"))
(setq org-cite-csl-styles-dir (concat cwd "/csl-styles/"))
(setq org-cite-csl-locales-dir (concat cwd "/csl-locales/"))

;; Configure citation export processors for CSL
(setq org-cite-export-processors '((t csl)))

;; Determine publishing directory from environment variable
(defvar publish-dir (or (getenv "PUBLISH_DIR") "./artifact/"))

;; Define the publishing project
(setq org-publish-project-alist
      (list
       (list "lantern-site"
             :base-directory "."
             :base-extension "org"
             :publishing-directory publish-dir
             :publishing-function 'org-html-publish-to-html
             :recursive t
             :auto-sitemap nil
             :exclude "presentations/contents/.*"
             :html-preamble nil
             :html-postamble nil
             :section-numbers nil
             :html-validation-link nil
             )))

(message (format "Publishing to: %s" publish-dir))
(org-publish-all t)