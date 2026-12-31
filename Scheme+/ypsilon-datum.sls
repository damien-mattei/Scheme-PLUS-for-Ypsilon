#!r7rs
;; Translated from Scheme+ for IronScheme (ironscheme-datum.sls) for Ypsilon.
;; ypsilon-datum.sls
;; Ypsilon version (Ypsilon 2.0.9)
;; The datum of a syntax object , for the libraries of Scheme+ that work on syntax objects and on raw data (the infix parser
;; is called at expansion time and by the converter). The macro expander of Ypsilon gives wrapped syntax objects ,
;; as Chez : the syntax object of a list can be an object of its own , or a list of syntax objects. So here :
;; - syntax-object? (and syntax? of Racket) : a syntax object , or a pair or a vector that contains one ;
;; - syntax->datum : the datum of a syntax object , or raw data as they are ;
;; - syntax-object->list : the list of the syntax objects of a syntax list , #f when it is not a list ;
;; - syntax-e of Racket , used on identifiers and literals.
;;
;; This file is part of Scheme+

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

(library (Scheme+ ypsilon-datum)

  (export syntax-object? syntax-object->datum syntax-object->list
	  syntax? syntax-e ; syntax? and syntax-e of Racket , exported by (Scheme+ ypsilon-compat)
	  (rename (syntax-object->datum syntax->datum))) ; imported by the libraries of Scheme+

  (import (rnrs))

;; a wrapped syntax object : neither a pair , a vector nor a plain datum
(define (wrapped? x)
  (not (or (pair? x) (null? x) (vector? x) (symbol? x) (number? x) (string? x) (char? x) (boolean? x) (bytevector? x)
	   (procedure? x) (eof-object? x))))

(define (syntax-object? x)
  (cond ((pair? x) (or (syntax-object? (car x)) (syntax-object? (cdr x))))
	((vector? x) (exists syntax-object? (vector->list x)))
	(else (or (identifier? x) (wrapped? x)))))

(define (syntax-object->datum x) (if (syntax-object? x) (syntax->datum x) x))

(define (syntax? x) (syntax-object? x))
(define (syntax-e s) (syntax-object->datum s))

(define (syntax-object->list s)
  (syntax-case s ()
    (() '())
    ((a . b) (let ((r (syntax-object->list #'b))) (and r (cons #'a r))))
    (_ #f)))

) ; end library
