;; quicksort : sorts a vector of integers with a procedure of comparison given as argument.
;; One of the R7RS benchmarks of Larceny , https://github.com/larcenists/larceny (test/Benchmarking/R7RS) , used too by
;; https://github.com/ecraven/r7rs-benchmarks , based on the Gabriel and Gambit benchmarks. Probably from the thesis of Lars Hansen (quick-1 , figure 35 , page 132).
;; Changes : the vector is filled by another generator of random integers ; the parameters are in the program , not read in a file ; when for an if without else.
;; This is the version in Scheme+ , with the type annotation ; the one in Scheme is in quicksort.sps.
;; To see the code produced : <path of Scheme+ for Ypsilon>/curly-infix2prefix4ypsilon quicksort+.scm

(import (except (rnrs) partition) (only (rnrs r5rs) exact->inexact inexact->exact modulo quotient remainder) (Scheme+) (bench-common))
ANNOTATION-ON

(define (quick-1 v less?)

  (define (helper left right)
    (type fixnum? left right)
    (if {left < right}
        then
          {median <+ (partition v left right less?)}
          (type fixnum? median)
          (if {median - left < right - median}
              then
                (helper left {median - 1})
                (helper {median + 1} right)
              else
                (helper {median + 1} right)
                (helper left {median - 1}))
        else
          v))

  (helper 0 {(vector-length v) - 1}))

(define (partition v left right less?)
  (type #(fixnum?) v) ; a vector of fixnums
  (type ℕ left right)
  {mid <+ v[right]}

  (define (uploop i)
    (type fixnum? i)
    {k <+ i + 1}
    (type ℕ k)
    (if {k < right and (less? v[k] mid)}
        (uploop k)
        k))

  (define (downloop j)
    (type fixnum? j)
    {k <+ j - 1}
    (type ℕ k)
    (if {k > left and (less? mid v[k])}
        (downloop k)
        k))

  (define (ploop i j)
    (type fixnum? i j)
    {k <+ (uploop i)}
    {l <+ (downloop j)}
    (type ℕ k l)
    {tmp <+ v[k]}
    {v[k] := v[l]}
    {v[l] := tmp}
    (if {k < l}
        then
          (ploop k l)
        else
          {v[l] := v[k]}
          {v[k] := v[right]}
          {v[right] := tmp}
          k))

  (ploop {left - 1} right))

(define v0 (random-vector 10000 1000000))

(run-benchmark "quicksort" "Scheme+"
  (lambda () (run-times 250 (lambda () (quick-1 (vector-copy v0) (hide (lambda (x y) (type fixnum? x y) {x < y}))))))
  sorted?)
