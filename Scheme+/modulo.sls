#!r7rs
;; Translated from Scheme+ for Sagittarius (modulo.sls) for Ypsilon.



(library (Scheme+ modulo)

  (export
	%
	orig-%)

  (import
	(only (rnrs)
	      define ... _)
	(only (rnrs r5rs) modulo)
	(Scheme+ ypsilon-compat))


  


  (define % modulo)
  (define orig-% modulo)
  




 ;  end library

) ; end library
