(defvar *projdir* (concatenate 'string (uiop:getenv "HOME") "/Projects"))

(defun list-projs ()
  (mapcar (lambda (dir) (car (last (pathname-directory dir))))
	  (uiop:subdirectories *projdir*)))

(defun print-projs ()
  (dolist (dir (list-projs))
    (format t "~A~%" dir)))
