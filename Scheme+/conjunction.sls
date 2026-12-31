#!r7rs
;; Translated from Scheme+ for Sagittarius (conjunction.sls) for Ypsilon.

(library (Scheme+ conjunction)

  (export
	&&)

  (import
	(only (rnrs)
	      apply define else null? ... _)
	(Scheme+ ypsilon-compat))

	

	(define (&& f . r)
	     
	   (cond ((null? r) f)
		 (f (apply && r))
		 (else #f)))
	



 ;  end library

) ; end library
