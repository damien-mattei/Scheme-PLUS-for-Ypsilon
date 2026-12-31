#!r7rs
;; Translated from Scheme+ for Sagittarius (int.sls) for Ypsilon.

(library (Scheme+ int)

  (export
	int)

  (import
	(only (rnrs)
	      define truncate ... _)
	(only (rnrs r5rs) inexact->exact)
	(Scheme+ ypsilon-compat))


  


;; (int -3.7)
;; -3
(define (int x)
  (inexact->exact (truncate x)))

) ; end library
