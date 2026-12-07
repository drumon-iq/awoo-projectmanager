(defvar *editor* "st -e nvim")
(defvar *projdir* (concatenate 'string (uiop:getenv "HOME") "/Projects"))
(defvar *projdatadir* (concatenate 'string *projdir* "/.projdata/"))
(defvar *notedir* (concatenate 'string *projdatadir* "notes/"))
(defvar *tododir* (concatenate 'string *projdatadir* "todo/"))
(defvar *researchdir* (concatenate 'string *projdatadir* "research/"))

(defun list-projs ()
  (mapcar (lambda (dir) (car (last (pathname-directory dir))))
	  (uiop:subdirectories *projdir*)))

(defun print-projs ()
  (dolist (dir (list-projs))
    (format t "~A~%" dir)))

(defun ensure-exists-projdata ()
  (mapcar (lambda (dir) (ensure-directories-exist dir))
	  (list *notesdir* *tododir* *researchdir*)))

(defun interactive-select-project ()
  (uiop:run-program (list "dmenu" "-p" "Selecione o Projeto:")
		     :output '(:string :stripped t)
		     :input (make-string-input-stream (format nil "~{~A~%~}" (list-projs)))))

(defun get-project-file (dir)
  (concatenate 'string dir (interactive-select-project) ".md"))

(defun get-planner ()
  (concatenate 'string *projdatadir* "planner.md"))

(defun open-editor-on (file)
  (uiop:run-program (concatenate 'string *editor* " " file)))

(defun interactive-open-note () (open-editor-on (get-project-file *notedir*)))
(defun interactive-open-research () (open-editor-on (get-project-file *researchdir*)))
(defun interactive-open-todo () (open-editor-on (get-project-file *tododir*)))
(defun interactive-open-planner () (open-editor-on (get-planner)))
