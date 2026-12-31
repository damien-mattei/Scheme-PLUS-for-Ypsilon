#!r7rs
;; Translated from Scheme+ for Sagittarius (condx-for-syntax.sls) for Ypsilon.
;; The procedures used by the macros of (Scheme+ condx) at expansion time (meta in Chez).

(library (Scheme+ condx-for-syntax)

  (export
	named?)

  (import
	(only (rnrs)
	      and define eq? identifier? ... _)
	(only (Scheme+ ypsilon-datum)
	      syntax->datum)
	(Scheme+ ypsilon-compat))

(define (named? id name)
  (and (identifier? id) (eq? (syntax->datum id) name)))

) ; end library
