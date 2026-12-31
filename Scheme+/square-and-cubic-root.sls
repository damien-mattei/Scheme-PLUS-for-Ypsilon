#!r7rs
;; Translated from Scheme+ for Sagittarius (square-and-cubic-root.sls) for Ypsilon.

(library (Scheme+ square-and-cubic-root)

  (export
	√
	∛)

  (import
	(only (rnrs)
	      / define expt lambda sqrt ... _)
	(Scheme+ ypsilon-compat))


  


  ;; (√ 2)
  ;; 1.4142135623730951
  (define √ sqrt)

  ;; (∛ 7)
  ;; 1.912931182772389
  (define ∛ (lambda (x) (expt x (/ 1 3))))

) ; end library
