;; Real Big Stuff

(tool-bar-mode -1) 
(scroll-bar-mode -1)
(load-theme 'modus-vivendi t)

;; Melpa Package Init
(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/"))
(package-initialize)
(package-refresh-contents)

;; !!!!  Packages !!!!

;; Evil
(unless (package-installed-p 'evil)
  (package-install 'evil))

(require 'evil)
(evil-mode 1)

;; Treemacs
(unless (package-installed-p 'treemacs)
  (package-install 'treemacs))

(require 'treemacs)
(treemacs 1)

(unless (package-installed-p 'treemacs-evil)
  (package-install 'treemacs-evil))

(require 'treemacs-evil)
('treemacs-evil 1)

;; PACKAGE_INS

(unless (package-installed-p 'PACKAGE_INS)
  (package-install 'PACKAGE_INS))

(require 'PACKAGE_INS)
('PACKAGE_INS 1)


