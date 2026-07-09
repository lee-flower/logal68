(load "toc-gen.lisp")
(defvar *toc-chars* nil)
(with-open-file (f "CONTENTS.txt" :direction :input)
  (do ((c (read-char f) (read-char f nil 'the-end)))
      ((not (characterp c)) "ends here")
    (push c *toc-chars*)))
(let* ((toc-struct (parse-toc (reverse *toc-chars*)))
       (toc-html (render-toc toc-struct)))
  (with-open-file (w "index.html"
                     :direction :output
                     :if-exists :append)
    (princ toc-html w)
    (format w "</div>~%</body>~%</html>~%")))
