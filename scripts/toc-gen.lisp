(defstruct (toc-entry (:conc-name te-))
  "Single entry of Table of Contents"
  (text "" :type string)
  (level 1 :type fixnum)
  (children nil))

(defun build-toc (current-entries new-entry)
  (let* ((last-entry (first current-entries))
	       (level-difference (- (te-level new-entry)
			                        (te-level last-entry))))
    (if (= level-difference 1)
	      (push new-entry (te-children last-entry))
	      (build-toc (te-children last-entry) new-entry))))

(defun parse-toc (toc-chars)
  (let ((toc-obj nil)
	      (entry-level 0)
	      (entry-text nil)
	      (parser-state 'waiting-level))
    (do* ((c toc-chars (cdr c)))
	       ((null c) "OK")
      (when (and (equal parser-state 'waiting-level) (char/= (car c) #\Space))
        (setf parser-state 'parse-level))
      (when (and (not (equal parser-state 'waiting-level)) (char/= (car c) #\Newline))
        (push (car c) entry-text))
      (when (equal parser-state 'parse-level)
        (when (char= (car c) #\.) (incf entry-level))
        (when (char= (car c) #\Space) (setf parser-state 'parse-entry)))
      (when (and (equal parser-state 'parse-entry) (char= (car c) #\Newline))
	          (let ((entry (make-toc-entry
			                    :text (concatenate 'string (reverse entry-text))
			                    :level entry-level)))
	            (if (= (te-level entry) 1)
		              (push entry toc-obj)
		              (build-toc toc-obj entry))
		          (setf entry-text nil
                    entry-level 0
		                parser-state 'waiting-level))))
    toc-obj))

(defmacro push-string (item place)
  "PUSH STRING"
  `(setq ,place (concatenate 'string ,item ,place)))

(defun generate-anchor (text-with-number)
  "Generate anchor from text.

text - The text of toc entry or heading"
  (let ((anchor-link nil)
        (anchor-number nil)
        (anchor-text nil)
        (parse-link nil)
        (len (length text-with-number)))
    (do* ((i 0 (1+ i)) (c (aref text-with-number i) (aref text-with-number
                                                          (if (= i len) 0 i))))
         ((= i len) "END of TEXT")
      (when (and (or (alphanumericp c) (char= c #\.)) (null parse-link))
        (push c anchor-number))
      (when parse-link
        (push c anchor-text)
        (if (null (alphanumericp c))
            (push #\- anchor-link)
            (push (char-downcase c) anchor-link)))
      (when (char= c #\Space)
        (setq parse-link t)))
    (values (coerce (reverse anchor-number) 'string)            
            (coerce (reverse anchor-link) 'string)
            (coerce (reverse anchor-text) 'string))))

(defun render-toc (toc-entries)
  (let ((toc-html nil))
    (push-string (format nil "</ul>~%") toc-html)
    (dolist (toc-entry toc-entries)
      (push-string (format nil "</li>~%") toc-html)
      (when (te-children toc-entry)
	      (push-string (render-toc (te-children toc-entry)) toc-html))
      (push-string (multiple-value-bind (anchor-number anchor-link anchor-text) (generate-anchor (te-text toc-entry))
                       (format nil "<li class=\"toc-item\">
<span class=\"toc-number\">~a</span>
<a class=\"toc-anchor\" href=\"#~a-~a-~a\">~a</a>"
                               anchor-number
                               (if (= (te-level toc-entry) 1) "chapter" "section")
                               anchor-number anchor-link anchor-text))
                   toc-html))
    (push-string (format nil "<ul class=\"toc-items\">~%") toc-html)
    toc-html))
