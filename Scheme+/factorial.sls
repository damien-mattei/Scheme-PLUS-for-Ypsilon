#!r7rs
;; Translated from Scheme+ for Sagittarius (factorial.sls) for Ypsilon.

(library (Scheme+ factorial)

  (export
	!)

  (import
	(only (rnrs)
	      * - = define if ... _)
	(Scheme+ ypsilon-compat))

  


(define (! n)
  (if (= n 0)
      1
      (* n (! (- n 1)))))

) ; end library
