#!r7rs
;; Translated from Scheme+ for Sagittarius (set-values-plus.sls) for Ypsilon.
;;; Copyright © 2022-2026 Damien Mattei
;;;
;;; This library is free software: you can redistribute it and/or modify
;;; it under the terms of the GNU Lesser General Public License as
;;; published by the Free Software Foundation, either version 3 of the
;;; License, or (at your option) any later version.
;;;
;;; This library is distributed in the hope that it will be useful, but
;;; WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
;;; Lesser General Public License for more details.
;;;
;;; You should have received a copy of the GNU Lesser General Public
;;; License along with this program.  If not, see
;;; <http://www.gnu.org/licenses/>.



(library (Scheme+ set-values-plus)

  (export
	set!-values-plus
	return-values
	create-return-values)

  (import
	(only (rnrs)
	      ... _ apply call-with-values define-syntax exp lambda syntax-rules values)
	(Scheme+ ypsilon-compat))


;; assign several values , to variables , elements of vectors , etc , with the assignment operator of Scheme+ : <-
;; the values are first kept in temporary variables : with a wrong number of values nothing is assigned
;; > (set!-values-plus (x ($bracket-apply$ T 1)) (values 2 7))
(define-syntax set!-values-plus
  (syntax-rules ()
    ((_ (var ...) expr)
     (set!-values-plus (var ...) () expr))
    ((_ () ((var tmp) ...) expr) ; each variable has its temporary variable
     (call-with-values
       (lambda () expr)
       (lambda (tmp ...)
	 (<- var tmp)
	 ...
	 (values)))) ; no result
    ((_ (var0 var1 ...) (pair ...) expr)
     (set!-values-plus (var1 ...) (pair ... (var0 tmp)) expr))))

;; > (return-values (values 1 2 3))
;; 1
;; 2
;; 3
;; > (return-values (values 1))
;; 1
;; > (return-values 1)
;; 1
;; > (return-values (sin 0.7))
;; 0.644217687237691
(define-syntax return-values
    (syntax-rules ()
      ((_ expr) (call-with-values (lambda () expr)
                                  values))))

;; > ((create-return-values 3))
;; 3
;; > ((create-return-values (values 1 2 3)))
;; 1
;; 2
;; 3
(define-syntax create-return-values
    (syntax-rules ()
      ((_ expr) (lambda () (return-values expr)))))

) ; end library
