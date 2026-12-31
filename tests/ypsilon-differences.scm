;; ypsilon-differences.scm : the known differences of Ypsilon in the tests of Scheme+ (with Racket , the reference)
;; Each entry is (reason form expected actual) , the texts that (tests rackunit) writes for a failed check. A failed check
;; equal to an entry is counted as a known difference of Ypsilon , not as a failure ; a check that fails with another
;; value is a failure.
;; This file is part of Scheme+ for Ypsilon

;; (/ x 0) , x a flonum , 0 the exact zero : Racket raises exn:fail:contract:divide-by-zero , Ypsilon returns an infinity
;; or a NaN (as (/ 1.5 0.)) , with and without annotation : the check-exn of the test fails
(no-divide-by-zero-error
 "((λ () (p46-divide-on x i)))"
 "an-error"
 "no-error")

;; (log -0.0) without annotation : the complex number -inf.0+3.141592653589793i in Ypsilon , -inf.0 in Racket ; the fllog of the
;; annotation gives -inf.0
(log-of-minus-zero
 "(p43-pos -0.0 +nan.0)"
 "(-0.0 -inf.0+3.141592653589793i 0.0 +nan.0 +nan.0 +nan.0)"
 "(-0.0 -inf.0 0.0 +nan.0 +nan.0 +nan.0)")

;; (min 0 -0.0) and (min -0.0 0) , two equal numbers : min gives the first one , flmin (written by the annotation) the second one
(min-of-equal-zeros
 "(p46-on x i)"
 "(0.0 0.0 -0.0 0.0 0 0 +nan.0 -0.0 0.0 #f #t #t #f #t 1.0 1.0)"
 "(0.0 0.0 -0.0 0.0 0 0 +nan.0 0.0 -0.0 #f #t #t #f #t 1.0 1.0)")
