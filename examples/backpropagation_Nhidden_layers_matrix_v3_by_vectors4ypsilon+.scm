;; Translated from Scheme+ for Sagittarius (backpropagation_Nhidden_layers_matrix_v3_by_vectors4sagittarius+.scm) for Ypsilon.
; Deep Learning : back propagation, gradient descent, neural network with N hidden layers

; The algorithm of back propagation of the gradient in a
; neural network with N hidden layers.

;  D. Mattei

; Ypsilon version , translated from the version of Scheme+ for Chez Scheme (itself translated from
; examples/racket/backpropagation_Nhidden_layers_matrix_v3_by_vectors+.rkt of Scheme+ for Racket by the way of
; Guile) : the overloading is the one of Scheme+ (overload-operator , overload-square-brackets , overload-procedure) ,
; made in the library (matrix-by-vectors) and in this program.
; how to run it (Scheme+ for Ypsilon) , in the directory examples/ of Scheme+ for Ypsilon :
;   make
;     converts the Scheme+ files of the directory , this program and the library (matrix-by-vectors) of
;     matrix-by-vectors+.scm , in output_files_directory/
;   make retro
;     runs the converted program by ypsilon+ , as by hand :
;       YPSILON_SITELIB=output_files_directory ../ypsilon+ output_files_directory/backpropagation_Nhidden_layers_matrix_v3_by_vectors4ypsilon+.sps
;   (the ypsilon of Ypsilon 2.0.9 : the one written in ../.ypsilon by make)
; Differences with Racket :
;   - the class of Racket (class object% , init-field , define/public , new , send) is a record (R6RS) : the network is
;     built by make-BackPropagationNetwork , with named arguments (R6RS has no keywords : 'nbiter 5000 , a quoted
;     symbol and its value) , and a method is a procedure that takes the network as its first argument :
;     (train r1 Lexamples1) ;
;   - a new variable is defined by <+ (in Racket <- defines it when it is not yet defined) ;
;   - the loops of Racket (for , for/sum , for/vector) are loops of Scheme+ (for-each-in , in-range , reversed) and the
;     comprehensions of SRFI 42 (vector-ec , list-ec) are map and vector-map ;
;   - random of Racket is written below (the minimal standard generator of Park and Miller , with a fixed seed , the
;     same numbers as in Scheme+ for Larceny) , current-inexact-milliseconds with the jiffies of R7RS , tanh (absent from R6RS) with exp , and
;     format is the one of the library (Scheme+ ypsilon-names) ;
;   - no plot : the Harmonic Oscillator of the Racket version (learning drawn by plot) is not here ;
;   - the types of the fields of the record are written again in each procedure that uses them.

(import (except (rnrs) *) ; vector-map of R6RS (without the index of SRFI 43) , define-record-type
	(only (scheme base) vector-append) ; vector-append of R7RS
	(only (scheme time) current-jiffy jiffies-per-second)
	(except (Scheme+) ·)
	(matrix-by-vectors) ; * and · overloaded for the matrices , in place of the * of R6RS and the · of Scheme+
	(only (Scheme+ ypsilon-names) format)) ; the format of Racket and Guile

ANNOTATION-ON

;; the overloading of Scheme+ : + of two vectors appends them (binary overload , returns a vector)
(overload-operator + (vector?) vector-append (vector? vector?))

;; the overloads of the library (matrix-by-vectors+) , restated for the type annotation as in Racket (nothing at run
;; time : the library makes them) : M[i j] is a flonum (matrix-vect-ref) , M[i] a vector , M · v a vector
(require-overload-square-brackets (ℝ) matrix-vect-ref matrix-vect-set! (matrix-vect? number? number?))
(require-overload-square-brackets (vector?) matrix-vect-line-ref matrix-vect-line-set! (matrix-vect? number?))
(require-overload-operator · multiply-matrix-vector (matrix-vect? vector?))

(type ℝ pi)
(define pi {4.0 * atan(1.0)})

;; a fixed seed , as in Racket : the results are the same at each run ; the minimal standard generator of Park and
;; Miller : the state is an integer in [1 , 2147483646] ; (random-real) is a real in ]0 , 1.0[ ,
;; (random-integer k) an integer in [0 , k[
(define random-state 7)

(define (random-next!)
  {random-state <- (mod {random-state * 16807} 2147483647)}
  random-state)

(define (random-real)
  {(inexact (random-next!)) / 2147483647.0})
(type ((ℝ) procedure? ()) random-real) ; (random-real) is a flonum

(define (random-integer k)
  (div {(random-next!) * k} 2147483647))

;; the milliseconds , by the jiffies of R7RS
(define (current-inexact-milliseconds)
  {1000.0 * (inexact current-jiffy()) / (inexact jiffies-per-second())})

;; tanh is not in R6RS
(define (tanh x)
  (type ℝ x)
  {1.0 - 2.0 / {1.0 + (exp {2.0 * x})}})

(define (uniform-dummy dummy1 dummy2) {-1.0 + random-real() * 2.0}) ; flonums

; return a random number between [inf, sup]
(define (uniform-interval inf sup)
  (type ℝ inf sup)
  {gap <+ sup - inf}
  {inf + gap · random-real()})

(overload-procedure uniform uniform-interval (real? real?))

; sigmoïde
(define (σ z̃)
  (type ℝ z̃)
  {1.0 / (1.0 + (exp (- z̃)))})

; some derivatives
(define (der_tanh z z̃)
  (type ℝ z)
  {1.0 - z ²})

(define (der_σ z z̃)
  (type ℝ z)
  {z · {1.0 - z}})

(define (der_atan z z̃)
  (type ℝ z̃)
  {1.0 / (1.0 + z̃ ²)})

#| this is a Scheme multi line comment (just to test the parser)
|#


(define-record-type (BackPropagationNetwork new-BackPropagationNetwork BackPropagationNetwork?) ; network back propagation
  (fields (immutable nc nbp-get-nc) ; the vector of the layers of the network
	  (immutable nbiter nbp-get-nbiter)
	  (immutable ηₛ nbp-get-ηₛ)
	  (immutable activation_function_hidden_layer nbp-get-activation_function_hidden_layer)
	  (immutable activation_function_output_layer nbp-get-activation_function_output_layer)
	  (immutable activation_function_hidden_layer_derivative nbp-get-activation_function_hidden_layer_derivative)
	  (immutable activation_function_output_layer_derivative nbp-get-activation_function_output_layer_derivative)
	  (immutable measure-time nbp-get-measure-time) ;; measures the elapsed time every 1000 iterations in train
	  (immutable z nbp-get-z)
	  (immutable z̃ nbp-get-z̃)
	  (immutable M nbp-get-M)
	  (immutable ᐁ nbp-get-ᐁ))) ; end record


;; the constructor with named arguments , as the init-field of the class of Racket (R6RS has no keywords : a quoted
;; symbol followed by its value) :
;; (make-BackPropagationNetwork 'nc #(1 2 1) 'nbiter 5000 ...) ; the layers z , z̃ , ᐁ and the matrices M are created
;; from nc
(define (make-BackPropagationNetwork . arguments)

  ;; the value given for the argument named name , else its default
  (define (argument name default)
    (let loop ((args arguments))
      (cond ((null? args) default)
	    ((null? (cdr args)) (error 'make-BackPropagationNetwork "no value for the argument" (car args)))
	    ((eq? (car args) name) (cadr args))
	    (else (loop (cddr args))))))

  {nc <+ (argument 'nc #(2 3 1))}
  {nbiter <+ (argument 'nbiter 10000)}
  {ηₛ <+ (argument 'ηₛ 1.0)}
  {activation_function_hidden_layer <+ (argument 'activation_function_hidden_layer tanh)}
  {activation_function_output_layer <+ (argument 'activation_function_output_layer tanh)}
  {activation_function_hidden_layer_derivative <+ (argument 'activation_function_hidden_layer_derivative der_tanh)}
  {activation_function_output_layer_derivative <+ (argument 'activation_function_output_layer_derivative der_tanh)}
  {measure-time <+ (argument 'measure-time #f)}

  (type #() nc)
  (type ℕ {nc[]})

  {lnc <+ (vector-length nc)}

  ;; the actual inputs will be given with the procedure forward_propagation
  {z <+ (vector-map (lambda (lg) (make-vector lg 0.0))
		    nc)}
  (display "z=") (display z) (newline)

  ;; z̃[0] is not used as z[0] is x, the initial data
  {z̃ <+ (vector-map (lambda (lg) (make-vector lg 0.0))
		     nc)}
  (display "z̃=") (display z̃) (newline)

  (type vector? M) ; M is a vector
  (type matrix-vect? {M[]}) ; elements of M are matrix-vect
  {M <+ (make-vector {lnc - 1})} ;; Matrix-vect
  (for-each-in (n (in-range {lnc - 1}))
	       {M[n] <- create-matrix-vect-by-function(uniform-dummy nc[n + 1] {nc[n] + 1})})
  (display "M=") (display M) (newline)
  (newline)

  {ᐁ <+ (vector-map (lambda (lg) (make-vector lg 0.0))
		    nc)}
  (display "ᐁ=") (display ᐁ) (newline)

  (display "nbiter=") (display nbiter) (newline)

  (new-BackPropagationNetwork nc nbiter ηₛ
			      activation_function_hidden_layer activation_function_output_layer
			      activation_function_hidden_layer_derivative activation_function_output_layer_derivative
			      measure-time z z̃ M ᐁ))


(define (forward_propagation nbp x) ; takes the inputs and propagates them
  ;; the fields of the network , with their types (written at the level of the class in Racket)
  {z <+ (nbp-get-z nbp)}
  {z̃ <+ (nbp-get-z̃ nbp)}
  {M <+ (nbp-get-M nbp)}
  {activation_function_hidden_layer <+ (nbp-get-activation_function_hidden_layer nbp)}
  {activation_function_output_layer <+ (nbp-get-activation_function_output_layer nbp)}
  (type vector? z {z[]} z̃ {z̃[]} M)
  (type ℝ {z[][]} {z̃[][]})
  (type matrix-vect? {M[]}) ; M[i] · z_1 calls multiply-matrix-vector directly
  (type vector? x)
  (when {vector-length(x) ≠ vector-length(z[0])}
    (display "forward_propagation : Wrong number of inputs!") (newline)
    (exit #f))

  {z[0] <- x} ; the bias is not modified

  {n <+ vector-length(z)}
  (type vector? z_1)
  (declare z_1)

  (declare i) ; because the variable will be used outside the 'for' loop too
  (type ℕ i)
  (for ({i <- 0} {i < n - 2} {i <- i + 1}) ; personnal 'for' definition as in Javascript,C,C++,Java
       {z_1 <- #(1.0) + z[i]} ; + operator has been overloaded to append scheme vectors
       {z̃[i + 1] <- M[i] · z_1} ; z̃ = matrix * vector , return a vector
       #| computes the responses of the hidden neurons
       i also use Neoteric Expression :https://sourceforge.net/p/readable/wiki/Rationale-neoteric/
       example: {map(sin '(0.2 0.7 0.3))}
       '(0.19866933079506122 0.644217687237691 0.29552020666133955)
       i also use Neoteric Expression to easily port Python code to Scheme+
       the original Python code was:
       z[i+1] = list(map(self.activation_function_hidden_layer,z̃[i+1]))
       the Scheme+ port is below: |#
       {z[i + 1] <- vector-map(activation_function_hidden_layer z̃[i + 1])}
       ) ; end for

  ;; computes the responses of the neurons of the output layer
  {z_1 <- #(1.0) + z[i]}
  {z̃[i + 1] <- M[i] · z_1} ; z̃ = matrix * vector , return a vector
  {z[i + 1] <- vector-map(activation_function_output_layer z̃[i + 1])})


;; modify coefficients layer
(define (update_weights M_i_o η z_input z_output z̃_output ᐁ_i_o მzⳆმz̃) ; derivative of activation function of the layer
  (type matrix-vect? M_i_o) ; M_i_o[j (i + 1)] calls matrix-vect-ref / matrix-vect-set! directly
  (type ℝ η)
  (type #(ℝ) ᐁ_i_o z_input z_output z̃_output)
  (type ((ℝ) procedure? (ℝ ℝ)) მzⳆმz̃) ; the derivative : 2 reals , returns a real

  {(len_layer_output len_layer_input_plus1forBias) <+ (dim-matrix-vect M_i_o)} ; use values and define-values to create bindings
  {len_layer_input <+ len_layer_input_plus1forBias - 1}

  (type ℕ j)
  (for-each-in (j (in-range len_layer_output)) ; line
	       (type ℕ i)
	       (for-each-in (i (in-range len_layer_input)) ; column , goes through the columns of the line except the bias
			    {M_i_o[j (i + 1)]  <-  M_i_o[j (i + 1)] + η · z_input[i] · მzⳆმz̃(z_output[j] z̃_output[j]) · ᐁ_i_o[j]})
	       ;; and update the bias
	       {M_i_o[j 0]  <-  M_i_o[j 0] + η * 1.0 * მzⳆმz̃(z_output[j] z̃_output[j]) * ᐁ_i_o[j]}))


(define (train nbp Lexamples) ; learns the weights from the examples
  ;; the fields of the network , with their types (written at the level of the class in Racket)
  {z <+ (nbp-get-z nbp)}
  {z̃ <+ (nbp-get-z̃ nbp)}
  {M <+ (nbp-get-M nbp)}
  {ᐁ <+ (nbp-get-ᐁ nbp)}
  {nbiter <+ (nbp-get-nbiter nbp)}
  {ηₛ <+ (nbp-get-ηₛ nbp)}
  {measure-time <+ (nbp-get-measure-time nbp)}
  (type ℕ nbiter)
  (type ℝ ηₛ)
  (type vector? z {z[]} z̃ {z̃[]} M ᐁ {ᐁ[]})
  (type ℝ {z[][]} {z̃[][]} {ᐁ[][]})
  (type matrix-vect? {M[]}) ; M[i][k j] calls matrix-vect-ref directly
  (type vector? Lexamples)
  {ip <+ 0} ; index of the current example
  (type ℕ ip)
  (declare x y)
  (type vector? y)
  (declare start-time end-time) ; to measure the elapsed time every 1000 iterations
  (type ℝ start-time end-time)
  (when measure-time
    {start-time <- current-inexact-milliseconds()})

  (type ℕ it)
  (for-each-in (it (in-range nbiter)) ; the number of iterations is fixed !
	       (when {it % 1000 = 0}
		 (display "it=") (display it) (newline)
		 (when {measure-time and it > 0}
		   {end-time <- current-inexact-milliseconds()}
		   (display "elapsed time for the last 1000 iterations (ms) : ")
		   (display {end-time - start-time})
		   (newline)
		   {start-time <- end-time}))

	       {x <- (car Lexamples[ip])}         ; a new example to learn
	       {y <- (cdr Lexamples[ip])}

	       (forward_propagation nbp x)       ; outputs computed for the current example, z_k and z_j are updated

	       ;; vector of the gradients of the output layer
	       {i <+ i_output_layer <+ vector-length(z) - 1} ; start at index i of the ouput layer
	       (type ℕ i k)
	       {ns <+ vector-length(z[i])}
	       (for-each-in (k (in-range ns))
			    {ᐁ[i][k] <- y[k] - z[i][k]})

	       {მzⳆმz̃ <+ (nbp-get-activation_function_output_layer_derivative nbp)}
	       (type ((ℝ) procedure? (ℝ ℝ)) მzⳆმz̃) ; the derivative : 2 reals , returns a real
	       {update_weights(M[i - 1] ηₛ z[i - 1] z[i] z̃[i] ᐁ[i] მzⳆმz̃)}

	       ;; back propagation in the hidden layers
	       {მzⳆმz̃ <- (nbp-get-activation_function_hidden_layer_derivative nbp)}
	       (for-each-in (i (reversed (in-range 1 i_output_layer)))
			    {nc1 <+ vector-length(z[i])}
			    {ns1 <+ vector-length(z[i + 1])}
			    (type ℕ j)
			    (for-each-in (j (in-range nc1))
					 ;; the for/sum of Racket
					 {sum <+ 0.0}
					 (for-each-in (k (in-range ns1))
						      {sum <- sum + მzⳆმz̃(z[i + 1][k] z̃[i + 1][k]) · M[i][k (j + 1)] · ᐁ[i + 1][k]})
					 {ᐁ[i][j] <- sum})
			    {update_weights(M[i - 1] ηₛ  z[i - 1] z[i] z̃[i] ᐁ[i] მzⳆმz̃)})

	       ;; chooses a new example at random
	       {ip <- random-integer(vector-length(Lexamples))}
	       )) ; end for it , end train


(define (test nbp Lexamples)
  ;; the fields of the network , with their types (written at the level of the class in Racket)
  {z <+ (nbp-get-z nbp)}
  (type vector? z {z[]})
  (type ℝ {z[][]})
  (display "Testing the examples:") (newline)
  {err <+ 0.0}
  (declare input expected_output ᐁ)
  (type ℝ ᐁ err)
  (type vector? expected_output)
  (for-each-in (input-expected_output (vector->list Lexamples))
	       {input <- (car input-expected_output)}
	       {expected_output <- (cdr input-expected_output)}
	       (forward_propagation nbp input)
	       (format #t "~a --> ~a : expected ~a~%" input {z[vector-length(z) - 1]} expected_output)
	       {ᐁ <- expected_output[0] - z[vector-length(z) - 1][0]} ; error on one element
	       {err <- err + ᐁ ²})                             ; the total quadratic error
  {err <- err * 0.5}
  (display "Error on examples=") (display err) (newline))


(newline)
(display "################## NOT ##################")
(newline)

{r1 <+ (make-BackPropagationNetwork 'nc #(1 2 1)
				    'nbiter 5000
				    'ηₛ 10.0
				    'activation_function_hidden_layer σ
				    'activation_function_output_layer σ
				    'activation_function_hidden_layer_derivative der_σ
				    'activation_function_output_layer_derivative der_σ)}

{Lexamples1 <+ #((#(1.0) . #(0.0))
		 (#(0.0) . #(1.0)))}  ; use pairs in Scheme instead of vectors in Python

(train r1 Lexamples1)

(test r1 Lexamples1)

(newline)


(display "################## XOR ##################")
(newline)

{r2 <+ (make-BackPropagationNetwork 'nc #(2 8 1)
				    'nbiter 250000
				    'ηₛ 0.1
				    'activation_function_hidden_layer σ
				    'activation_function_output_layer σ
				    'activation_function_hidden_layer_derivative der_σ
				    'activation_function_output_layer_derivative der_σ)}

{Lexamples2 <+ #( (#(1.0 0.0) . #(1.0))
		  (#(0.0 0.0) . #(0.0))
		  (#(0.0 1.0) . #(1.0))
		  (#(1.0 1.0) . #(0.0)) )}  ; use pairs in Scheme instead of vectors in Python

(train r2 Lexamples2)

(test r2 Lexamples2)

(newline)


(display "################## SINE ##################")
(newline)

{r3 <+ (make-BackPropagationNetwork 'nc #(1 70 70 1)
				    'nbiter 50000
				    'ηₛ 0.01
				    'activation_function_hidden_layer atan
				    'activation_function_output_layer tanh
				    'activation_function_hidden_layer_derivative der_atan
				    'activation_function_output_layer_derivative der_tanh
				    'measure-time #t)}

;; vectors by map (the vector-ec and list-ec of SRFI 42 in Racket)
{Llearning <+ (vector-map (lambda (x) (cons (vector x) (vector (sin x)))) ; use pairs in Scheme instead of vectors in Python
			  (list->vector (map (lambda (n) (uniform (- pi) pi))
					     (in-range 10000))))}

{Ltest <+ (vector-map (lambda (x) (cons (vector x) (vector (sin x)))) ; use pairs in Scheme instead of vectors in Python
		      (list->vector (map (lambda (n) (uniform {(- pi) / 2} {pi / 2}))
					 (in-range 10))))}

(train r3 Llearning)

(test r3 Ltest)

(newline)
