;; mbrot : the Mandelbrot set : floats in a loop.
;; One of the R7RS benchmarks of Larceny , https://github.com/larcenists/larceny (test/Benchmarking/R7RS) , used too by
;; https://github.com/ecraven/r7rs-benchmarks , based on the Gabriel and Gambit benchmarks.
;; Changes : the parameters are in the program , not read in a file ; when for an if without else.
;; This is the version in Scheme+ , with the type annotation ; the one in Scheme is in mbrot.sps.
;; To see the code produced : <path of Scheme+ for Ypsilon>/curly-infix2prefix4ypsilon mbrot+.scm

(import (rnrs) (only (rnrs r5rs) exact->inexact inexact->exact modulo quotient remainder) (Scheme+) (bench-common))
ANNOTATION-ON

(define (count r i step x y)
  (type flonum? r i step)
  (type fixnum? x y)
  {max-count <+ 64}
  {radius2 <+ 16.0} ; the square of the radius
  {cr <+ r + (exact->inexact x) * step}
  {ci <+ i + (exact->inexact y) * step}

  (define (loop zr zi c)
    (type flonum? zr zi)
    (type fixnum? c)
    (if {c = max-count}
        c
        else
          {zr2 <+ zr * zr}
          {zi2 <+ zi * zi}
          (if {zr2 + zi2 > radius2}
              c
              (loop {zr2 - zi2 + cr} {2.0 * (zr * zi) + ci} {c + 1}))))

  (loop cr ci 0))

(define (mbrot matrix r i step n)
  (type #(#(fixnum?)) matrix)
  (type ℕ n x y)
  (for ({y <+ n - 1} {y >= 0} {y := y - 1})
    (for ({x <+ n - 1} {x >= 0} {x := x - 1})
      {matrix[x][y] := (count r i step x y)})))

(define (test n)
  (type ℕ n)
  (type #(#(fixnum?)) matrix)
  (type ℕ i)
  {matrix <+ (make-vector n)}
  (for ({i <+ n - 1} {i >= 0} {i := i - 1})
    {matrix[i] := (make-vector n)})
  (mbrot matrix -1.0 -0.5 0.005 n)
  {matrix[0][0]})

(run-benchmark "mbrot" "Scheme+"
  (lambda () (run-times 150 (lambda () (test (hide 75)))))
  (lambda (r) {r = 5}))
