;;; ~/.config/doom/config.el -*- lexical-binding: t; -*-

(setq user-full-name "Mohit Kumar")
(setq user-mail-address "codingbymohit@gmail.com")

(setq doom-theme 'doom-gruvbox
      doom-font (font-spec :family "JetBrainsMono Nerd Font" :size 20))

(after! org
  (setq org-directory "~/org"))

(after! org-roam
  (setq org-roam-directory (file-truename "~/org")))

(defun my/open-refile ()
  "Open ~/org/Refile.org."
  (interactive)
  (find-file "~/org/Refile.org"))

(map! :leader
      "i" nil
      :desc "Open Refile" "i" #'my/open-refile)

(when (boundp '+dashboard-menu-sections)
  (add-to-list '+dashboard-menu-sections
               '("Open Refile"
                 :icon (nerd-icons-octicon "nf-oct-light_bulb" :face '+dashboard-menu-title)
                 :key "SPC i"
                 :action my/open-refile))
  (when-let* ((agenda-section (assoc "Open org-agenda" +dashboard-menu-sections)))
    (setcdr agenda-section (plist-put (cdr agenda-section) :key "SPC o A"))))
