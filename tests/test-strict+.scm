;; test-strict+.scm
;; Ypsilon 2.0.9 gives to a variable defined in a body by a constant the type of this constant , except in its strict mode
;; (tools/start.sps) : here these variables receive a value of another type. in-range of Scheme+ with numbers that are not integers.
;; This file is part of Scheme+ for Ypsilon
;; Author: Damien Mattei

(import (rnrs) (Scheme+) (tests rackunit))

(define (last-element l)
  {hit <+ #f}
  {n <+ 0}
  (while (not (null? l))
    {hit := (car l)}
    {n := n + 1.5}
    {l := (cdr l)})
  (list hit n))
(check-equal? (last-element (list 1 (vector 2))) '(#(2) 3.0))
(check-equal? (last-element '()) '(#f 0))

(define (assign-character v)
  {c <+ #\a}
  {c := v}
  c)
(check-equal? (assign-character "text") "text")

(check-equal? (in-range 3) '(0 1 2))
(check-equal? (in-range 5 0 -2) '(5 3 1))
(check-equal? (in-range 0.5 3) '(0.5 1.5 2.5))
(check-equal? (in-range 0 1 0.25) '(0 0.25 0.5 0.75))
(check-equal? (in-range 0 1 1/3) '(0 1/3 2/3))

(tests-report "test-strict")
