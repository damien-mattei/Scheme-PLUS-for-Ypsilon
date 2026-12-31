#!r7rs
;; Translated from Scheme+ for Sagittarius (repeat-until-for-syntax.sls) for Ypsilon.
;; The procedures used by the macros of (Scheme+ repeat-until) at expansion time (meta in Chez).

(library (Scheme+ repeat-until-for-syntax)

  (export
	named?)

  (import
	(only (rnrs)
	      and define eq? identifier? ... _)
	(only (Scheme+ ypsilon-datum)
	      syntax->datum)
	(Scheme+ ypsilon-compat)
	(Scheme+ nfx))

(define (named? id name)
  (and (identifier? id) (eq? (syntax->datum id) name)))

) ; end library
