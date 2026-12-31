#!r7rs
;; Translated from Scheme+ for Sagittarius (recursive-apply.sls) for Ypsilon.

(library (Scheme+ recursive-apply)

  (export
	recursive-apply)

  (import
	(only (rnrs)
	      apply car cdr define else list? map not null? procedure? ... _)
	(Scheme+ ypsilon-compat))


	

	;;(require Scheme+/atom)


	(define (recursive-apply L)

	  (cond ((not (list? L)) L) ;;((atom? L) L)
		;; now should be a list
		((null? L) L)
		((procedure? (car L)) ; something to evaluate
		 (apply (car L)
			(map recursive-apply (cdr L))))
		(else L))) ; a simple list of data
	



 ;  end library

) ; end library
