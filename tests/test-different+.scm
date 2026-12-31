;; test-different+.scm : the tests {x ≠ y} of the type annotation. In the place of a test of if , or of a loop , the final pass of
;; Ypsilon writes (if (= x y) b a) for (if (not (= x y)) a b) (generic-operations of SRFI-105/parser-common) : the results must be the
;; ones of the code without annotation

;; Damien Mattei

;; Copyright 2026 Damien MATTEI

;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

(import (rnrs) (Scheme+) (tests rackunit))

ANNOTATION-ON

;; the loop while
(define (flight k)
  (type fixnum? k)
  {len <+ 0}
  (type fixnum? len)
  (while {k ≠ 1}
    {k <- (if {fxremainder(k 2) = 0} fxquotient(k 2) {3 * k + 1})}
    {len <- len + 1})
  len)
(check-equal? (flight 27) 111)
(check-equal? (flight 1) 0)

;; the loop for
(define (sum-to n)
  (type ℕ n)
  {s <+ 0}
  (for ({i <+ 0} {i ≠ n} {i := i + 1})
    {s <- s + i})
  s)
(check-equal? (sum-to 10) 45)
(check-equal? (sum-to 0) 0)

;; a loop that only modifies a vector
(define (fill v)
  (type vector? v)
  {n <+ (vector-length v)}
  (type ℕ n)
  (for ({i <+ 0} {i ≠ n} {i := i + 1})
    {v[i] := i * i})
  v)
(check-equal? (fill (make-vector 4 0)) (vector 0 1 4 9))

;; if with two branches , of flonums , of fixnums , of a flonum and a fixnum
(define (compare x y) (type flonum? x y) (if {x ≠ y} 'different 'equal))
(check-equal? (list (compare 1.5 2.5) (compare 1.5 1.5) (compare 0.0 -0.0) (compare +nan.0 +nan.0)) '(different equal equal different))
(define (compare-integers i j) (type fixnum? i j) (if {i ≠ j} 'different 'equal))
(check-equal? (list (compare-integers 1 2) (compare-integers 3 3)) '(different equal))
(define (compare-mixed x i) (type flonum? x) (type fixnum? i) (if {x ≠ i} 'different 'equal))
(check-equal? (list (compare-mixed 1.5 1) (compare-mixed 3.0 3)) '(different equal))

;; if with one branch , with then and else , when with a definition , and the test as a value
(define (one-branch i j) (type fixnum? i j) {r <+ 'equal} (if {i ≠ j} {r <- 'different}) r)
(check-equal? (list (one-branch 1 2) (one-branch 3 3)) '(different equal))
(define (blocks i j)
  (type fixnum? i j)
  {r <+ 0}
  (if {i ≠ j}
      then {r <- i} {r <- r + j}
      else {r <- 100})
  r)
(check-equal? (list (blocks 1 2) (blocks 3 3)) '(3 100))
(define (then-only i j) (type fixnum? i j) {r <+ 0} (if {i ≠ j} then {r <- i + j}) r)
(check-equal? (list (then-only 1 2) (then-only 3 3)) '(3 0))
(define (with-when i j) (type fixnum? i j) {r <+ 0} (when {i ≠ j} {s <+ i + j} {r <- 2 * s}) r)
(check-equal? (list (with-when 1 2) (with-when 3 3)) '(6 0))
(define (value i j) (type fixnum? i j) {i ≠ j})
(check-equal? (list (value 1 2) (value 3 3)) '(#t #f))

(tests-report "test-different")
