<body>
  <p>
      <br>
  </p>
  <div align="center">
    <br>
  </div>
  <div align="center"><img moz-do-not-send="true" src="Scheme+io_fichiers/Scheme+.png" title="by Damien MATTEI"
        alt="Scheme+" width="290" height="65"></div>
    <h2 style="text-align: center;"><span style="color: #00cccc;"><i>Enhancing
          Scheme (and Lisp-like) language. </i></span></h2>
    <h2 style=" text-align: center;">Damien Mattei<br>
    </h2>
    <p style="text-align: center;"><i><br>
      </i></p>
    <p style="text-align: center;"><i>"Doubts are such tiny things. A mind with
        no room for doubts must have no room for thoughts either."</i> -<a href="https://www.ics.uci.edu/%7Epattis/"
        target="_blank">R. Patti</a></p>
    <p style="text-align: center;"><br>
    </p>
    <h1 style="text-align: center;"><b><span style="color: #000099;">Scheme+</span></b><b><span
          style="color: #999999;"> <font size="+2">version 24.0 for Ypsilon<br>
          </font></span></b></h1>
    <p><br>
    </p>
    <p><b>Documentation:</b> the API of Scheme+ for Ypsilon is almost identical to the one of Scheme+ for Racket ,
    see the <a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html" target="_blank">documentation of Scheme+ for Racket</a>.
    The differences are listed below (mainly : &lt;- and := only assign , a variable is defined with &lt;+ , and the
    programs are converted by a parser before Ypsilon runs them).</p>
    <p><b>Other versions:</b> Scheme+ for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket" target="_blank">Racket</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Guile" target="_blank">Guile</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kawa" target="_blank">Kawa</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chicken" target="_blank">CHICKEN</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chez" target="_blank">Chez Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gambit" target="_blank">Gambit</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-MIT" target="_blank">MIT Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Loko" target="_blank">Loko Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gauche" target="_blank">Gauche</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-s7" target="_blank">s7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gerbil" target="_blank">Gerbil</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Cyclone" target="_blank">Cyclone</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Sagittarius" target="_blank">Sagittarius</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Larceny" target="_blank">Larceny</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chibi" target="_blank">Chibi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Skint" target="_blank">Skint</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kaappi" target="_blank">Kaappi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-IronScheme" target="_blank">IronScheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Mosh" target="_blank">Mosh</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-TR7" target="_blank">TR7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Scheme48" target="_blank">Scheme48</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Foment" target="_blank">Foment</a> and for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Picrin" target="_blank">Picrin</a>.</p>

<h2><u>Version 24.0:</u></h2>
<p>The first version of Scheme+ for <a href="https://github.com/fujita-y/ypsilon" target="_blank">Ypsilon</a> , the Scheme of R6RS and
R7RS of Yoshikatsu Fujita (a virtual machine , and a compiler to native code with LLVM that works while the program runs) , with the
changes prepared for the version 24.0 of the other versions (their last release is the 23) : the libraries of Scheme+ and the parsers are
translated from <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Sagittarius" target="_blank">Scheme+ for Sagittarius</a> , with the same features : infix with operator precedence (Pratt parser) , chained
comparisons that evaluate a middle operand once ({0 &lt; f(x) &lt;= 3}) , superscripts , postfix , square brackets and slices , def
with return , overloading , declare-literal , the pragmas CARE-OF-QUOTES-ON / CARE-OF-QUOTES-OFF , the type annotation and the
translation of the loops for , while and do ... while of Scheme+ (LOOPS-OFF / LOOPS-ON) , the sweet-expressions (SRFI 110).</p>
<p>The macros of Scheme+ are written with syntax-case , in R6RS libraries. def , def-function and lambda+ bind return by a
parameter , and a return written in the template of another macro used in the body of def or lambda+ returns from it , as in Racket.
As in Racket , def makes its continuation only when return (or return-rec) is written in its body.</p>
<p>In a region ANNOTATION-ON , the variables of the do of R7RS have the type of their initial value , as those of let : no
<code>(type ...)</code> is needed in the body of the loop :</p>
<pre>
(define (sum-of-squares n)
  (type &#8469; n)
  (do ((k 0 {k + 1})
       (x 0.5 {x + 1.0})
       (sum 0.0 {sum + x * x}))
      ({k = n} sum)))
</pre>
<p>A variable keeps the type of its initial value ; when it changes , the programmer writes its type in the body of the loop , before
its use , for example <code>(type integer? p)</code> for a product that becomes greater than a fixnum. Ypsilon gives the right result
even without this type , but not all the versions of Scheme+ do.</p>

<h3 id="requirements">Requirements and build</h3>
<p><b>Ypsilon 2.0.9</b> (developed and tested on x86-64 under <b>Linux</b>) , and nothing else : the procedures of SRFI 1 , SRFI 69
(hash tables) , SRFI 25 (arrays) and the forms of Racket and Chez that Scheme+ uses are given by its libraries
(Scheme+ ypsilon-compat) and (Scheme+ ypsilon-names) , and match by (Scheme+ match) (the portable match of Alex Shinn).</p>
<p><b>Ypsilon 2.0.9 is built from its sources with one change</b>. It is the main branch of its repository , not yet a release (the last one
is 2.0.8). It needs CMake , and LLVM (version 10 to 15 , or 19) with clang and lld (the packages llvm-19-dev ,
clang-19 and lld-19 of Ubuntu) , whose programs must be in the PATH :</p>
<pre>
export PATH=/usr/lib/llvm-19/bin:$PATH
git clone https://github.com/fujita-y/ypsilon.git
cd ypsilon
git apply &lt;dir&gt;/tools/ypsilon-jit.patch
mkdir build
cd build
cmake -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$HOME/ypsilon ..
cmake --build . -j 8
cmake --install .
</pre>
<p><b><a href="tools/ypsilon-jit.patch">tools/ypsilon-jit.patch</a></b> : the native code made by Ypsilon keeps the addresses of its
variables during the call of a primitive ; when this primitive runs Scheme code (display on a port made in Scheme , as the parsers
do) these addresses can change , then the program stops or gives a wrong result , at some runs only. The patch reads them again after the
call. It is proposed to the author of Ypsilon (<a href="https://github.com/fujita-y/ypsilon/pull/178" target="_blank">pull request
178</a>). make checks it , and stops with a message when it is missing.</p>
<p>Then , in the directory of Scheme+ for Ypsilon (&lt;dir&gt;) :</p>
<pre>
make YPSILON=$HOME/ypsilon/bin/ypsilon
</pre>
<p>checks Ypsilon , writes its full path in .ypsilon (the scripts of the parsers , of the tests and of the examples use it , and the next
calls of make too) , and loads the 88 libraries of Scheme+ and of its parsers (about 10 s the first time). Ypsilon compiles a library
when it is loaded for the first time and keeps it : those of the parsers in compiled/parsers , those of your programs in
compiled/programs (or in the directory given by <code>YPSILON_ACC</code>) ; a library that is modified is compiled again by itself.
<b>make clean</b> removes what make , the tests and the examples wrote.</p>

<h3>Converting and running a program</h3>
<p><b>The programs are converted by the parser curly-infix2prefix4ypsilon</b> , then run by Ypsilon. &lt;dir&gt; is the
directory of Scheme+ for Ypsilon :</p>
<pre>
&lt;dir&gt;/curly-infix2prefix4ypsilon program+.scm &gt; program.sps

&lt;dir&gt;/ypsilon+ program.sps argument ...
</pre>
<p>ypsilon+ runs <code>ypsilon --r7rs --top-level-program --sitelib=&lt;dir&gt; program.sps argument ...</code>. The
other directories of libraries are given by <code>YPSILON_SITELIB</code> (separated by :).</p>
<p>A program begins with <code>(import (rnrs) (Scheme+))</code>. The options of the parser : <b>--verbose</b> ,
<b>--help</b>. The comments are not copied into the converted file. The parser gives the same code as the parser of
Racket (curly-infix2prefix4racket.rkt) , checked on 46 programs of Scheme+ in curly infix , and on
their 21 programs with the type annotation , before the final pass of Ypsilon :</p>
<ul>
<li><b>the first line is <code>#!r7rs</code></b> : without it Ypsilon reads the program with the lexical syntax of R6RS , that refuses
names as <code>+=</code> , <code>1+</code> or <code>-v</code> ;</li>
<li><b>the imports</b> : R6RS refuses two bindings for one name , the names given by the libraries of Scheme+ (define , if
, do , when , unless , break ...) are excluded from the other imports (<code>(except (rnrs) define do if ...)</code>) ,
except those of the same binding ; the names that the program defines and the imported names that it overloads are
excluded too ;</li>
<li><b>the bodies</b> : an expression before a definition , in a body of procedure , is made a definition
(<code>(define scheme+-dummy-1 (begin expr (if #f #f)))</code>) ;</li>
<li>the literal vectors are quoted ; the keywords #:k of Racket are symbols ;</li>
<li>the operations of the type annotation on fixnums (fx+ , fx* ...) become the generic ones of Ypsilon (see
<a href="#type-annotation">The type annotation</a>).</li>
</ul>
<p>Example :</p>

<pre>
(import (rnrs) (Scheme+))

(def (g n)
  (when {n &gt; 2} (return 'big))
  'small)

{v &lt;+ (vector 1 2 3)}
{v[0] &lt;- 9}
(display (list {3 * 2 + 1} (g 5) v {v[1 :]} {2 ** 10}))
</pre>
<p>displays <code>(7 big #(9 2 3) #(2 3) 1024)</code>.</p>

<h3 id="type-annotation">The type annotation</h3>
<p>In a region ANNOTATION-ON , with the forms <code>(type flonum? x)</code> , <code>(type fixnum? i)</code> ... , the
annotation of Scheme+ (the same as in Racket) specializes the operations : {x * y} of two flonums , {i + 1} of a
fixnum , v[i] of a vector ... In Ypsilon <b>the operations on fixnums are the original generic ones</b> , under the names
orig-+ orig-* orig-&lt; ... of (Scheme+) : the native code computes them without a call (fx+ of R6RS is a call , about 2 times slower) ,
and a program that overloads + does not change them. As in Guile , Gauche , s7 and Sagittarius , <b>they do not check the types</b>.
<b>The operations on flonums are fl+ , fl* , fl&lt; ...</b> : a little faster than the generic ones , and an exact 3 given for a flonum
is an error , as in Racket. A test {x &#8800; y} of an <code>if</code> or of a loop is written <code>(if (= x y) b a)</code> , because
Ypsilon calls <code>not</code>. The square brackets of a vector whose type is known are direct accesses (vector-ref).</p>
<p>For example :</p>
<pre>
(define (horner x)
  (type flonum? x)
  {1.0 + x * {2.0 + x * 3.0}})
</pre>
<p>is converted into :</p>
<pre>
(define (horner x)
  (fl+ 1.0 (fl* x (fl+ 2.0 (fl* x 3.0)))))
</pre>
<p>In a region ANNOTATION-ON the parser translates also the loops for , while and do ... while of Scheme+ , whose
variables are modified by an assignment at each turn , into loops with arguments , as the do of R7RS (SRFI-105/loops) :
see <a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html#%28part._loops-annotation%29" target="_blank">the manual</a>.
The test <code>tests/test-loops+.scm</code> (29 checks).</p>
<p>The benchmarks of Scheme+ are in <a href="examples/benchmarks">examples/benchmarks</a> (<b>run-benchmarks.sh</b>). All the versions give the same results. Without the annotation , the square brackets , that find the type of the container at each access , make the product of matrices about 4 times slower ; with it the four programs take from 0.85 to 1.15 times the time of the same programs written in Scheme.</p>
<p>Twelve other programs , most of them from the R7RS benchmarks of Larceny , are in
<a href="examples/benchmarks/r7rs/README.md">examples/benchmarks/r7rs</a> (<b>run-r7rs.sh</b>) , in Scheme and in Scheme+ with
the annotation.</p>

<h3 id="sweet-expressions">Sweet-expressions (SRFI 110)</h3>
<p>A program can be written with the indentation instead of the parenthesis , as with
<a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket/tree/main/SRFI-110" target="_blank">SRFI 110 for Racket</a> (its reader is
translated for Ypsilon : SRFI-110/kernel.sls) , with the curly infix and all of Scheme+ , the type annotation included.
It is converted by the parser sweet-infix2prefix4ypsilon , with the same options (--verbose , --help) :</p>
<pre>
&lt;dir&gt;/sweet-infix2prefix4ypsilon program-sweet+.scm &gt; program.sps
</pre>
<p>Example :</p>

<pre>
import (rnrs) (Scheme+)

define (fib n)
  if {n &lt; 2}
    n
    {fib{n - 1} + fib{n - 2}}

display fib(25)
</pre>
<p>is <code>(import (rnrs) (Scheme+)) (define (fib n) (if (&lt; n 2) n (+ (fib (- n 1)) (fib (- n 2))))) (display (fib 25))</code>.
An empty line ends an expression. As specified by SRFI 110 , a directive written alone at the beginning of a line
changes the reading from the next datum : <code>#!curly-infix</code> reads the rest of the file with the rules of SRFI
105 , <code>#!sweet</code> goes back to the sweet-expressions , <code>#!no-sweet</code> reads with the read of Ypsilon. The
parser gives the same code as the one of SRFI 110 for Racket , checked on 9 programs (and the 7 annotated ones , with
the annotation). The Makefile of examples/ converts the files named *-sweet+.scm with this parser , the other ones with
curly-infix2prefix4ypsilon.</p>

<h3>Differences with Scheme+ for Racket</h3>
<ul>
<li><b>&lt;- and := only assign</b> (set!) , they never define a variable : a variable is defined with <b>&lt;+</b> (or
define , declare). In Racket := and &lt;- define a name not yet bound. The parser writes a warning on stderr for an
assignment to a name defined nowhere in the program.</li>
<li>The procedures known by the infix parser (a procedure is not an operand) are those of Ypsilon and of (Scheme+).</li>
<li>The overloaded operator gets its original from the current binding of its name , from (rnrs) for a name of R6RS , or
from a library given by its name : <code>(overload-operator * (rnrs) multiply-matrix-matrix (matrix? matrix?))</code>.</li>
<li><b>error is the one of R6RS</b> : its first argument names the procedure ,
<code>(error 'dim-matrix "not a matrix" M)</code>.</li>
<li>R6RS has no keywords (#:nbiter , #!key) : the examples name the arguments by quoted symbols
(<code>(make-BackPropagationNetwork 'nbiter 5000 ...)</code>).</li>
<li>The records are those of R6RS (define-record-type with fields).</li>
<li>The arrays of SRFI 25 (make-array , shape , array-ref ...) , that the square brackets read , are given by
(Scheme+).</li>
<li>No source locations (the converted file is a new file).</li>
</ul>

<h3 id="rules">Rules of Ypsilon</h3>
<ul>
<li><b>A program or a library in prefix Scheme+ written by hand begins with <code>#!r7rs</code></b> , the converted files do : else
<code>+=</code> , <code>+&gt;</code> or <code>1+</code> are not names (R6RS).</li>
<li><b>A program that computes a lot on flonums is 1.5 to 3.5 times faster with a greater step of the garbage collector</b> : Ypsilon collects the
memory each time 2 to 4 MB have been allocated. The program sets it at its beginning :
<pre>
(import (rnrs) (Scheme+) (only (core) collect-trip-bytes))
(collect-trip-bytes 67108864) ; 64 MB
</pre>
The benchmarks of this repository do it , for the versions in Scheme too.</li>
<li><b>string-ref is slow on a long text that is not ASCII</b> : Ypsilon goes through the text from its beginning at each call. For a loop
use the list of its characters (string-&gt;list) , or a port.</li>
<li><b>(rnrs) and (scheme process-context) can not be imported together</b> : both give exit.</li>
<li><b>A library that overloads an operator excludes it from its imports</b> : the overload then defines a new binding ,
that the library can export and the programs import (instead of the one of R6RS) :
<pre>
(library (matrix-by-vectors)
  (export * · ...)
  (import (except (rnrs) *)
          (except (Scheme+) ·))
  ...
  (overload-operator * (rnrs) multiply-matrix-matrix (matrix-vect? matrix-vect?))
  (overload-operator * multiply-matrix-vector (matrix-vect? vector?))
  ...)
</pre>
The next overloads of a name add to its overloaded procedure , without assigning the name (an exported variable can not
be assigned in R6RS).</li>
<li><b>In a program , the overload of an imported name (as + , * or length) defines a new binding of the program</b> ,
as in Racket and Guile : the final pass of the parser excludes the name from the imports.</li>
<li>Differences with Racket found by the tests : the generic division of a flonum by the exact 0 (<code>(/ 1.5 0)</code>) is an
infinity or a NaN , not an error ; the generic <code>(log -0.0)</code> is the complex -inf.0+&#960;i (fllog , written by the type
annotation , gives -inf.0) ; <code>min</code> of 0.0 and -0.0 is the first one , <code>flmin</code> the second one.</li>
</ul>

<h3>Tests</h3>
<p><b>make test</b> (or tests/run-tests.sh) converts and runs the tests of Scheme+ , translated for Ypsilon , the test written in
sweet-expressions tests/sweet-expressions-sweet+.scm (converted by sweet-infix2prefix4ypsilon) , then the test suite of the
sweet-expression reader of the <a href="https://sourceforge.net/p/readable/code" target="_blank">Readable project</a>
(tests/run-sweet-testsuite.sps , 455 tests : all pass in the strict SRFI 105 mode ; 1 more test is not run , its expected result is not
readable by the read of Ypsilon ; in the mode of Scheme+ 448 pass , the 7 others are the curly brackets read as infix with precedence , as in
the other versions). The checks of rackunit are counted by the library (tests rackunit) of tests/rackunit.sls , each failed check is
displayed with its expected and actual values. 839 checks : 830 pass ; the 9 others are the known differences of Ypsilon , listed
with their reasons in <a href="tests/ypsilon-differences.scm">tests/ypsilon-differences.scm</a> and counted apart (the divisions by the exact 0 , then (log -0.0) and min of 0.0 and -0.0) : a check
that fails with another value is a failure.</p>

<h3>Examples</h3>
<p>In <a href="examples">examples/</a> , converted by <b>make</b> (the <a href="examples/Makefile">Makefile</a>) , or by
<b>make examples</b> in the directory of Scheme+ for Ypsilon : the converted files are in output_files_directory/.</p>
<ul>
<li><a href="examples/SssDyna%2B.scm">SssDyna+.scm</a> : the subset sum problem by dynamic programming (an array of
SRFI 25) , <b>make sssdyna</b>.</li>
<li><a href="examples/example-sweet%2B.scm">example-sweet+.scm</a> : a small program written with the sweet-expressions
(SRFI 110) and the type annotation (the sieve of Eratosthenes , Fibonacci , a product of matrices , Newton ...) ,
<b>make sweet</b>.</li>
<li><a href="examples/backpropagation_Nhidden_layers_matrix_v3_by_vectors4ypsilon%2B.scm">backpropagation_Nhidden_layers_matrix_v3_by_vectors4ypsilon+.scm</a>
: the neural network with N hidden layers and its back propagation , translated from Scheme+ for Racket (by the way of
Guile and Chez) , with the library <a href="examples/matrix-by-vectors%2B.scm">(matrix-by-vectors)</a> (* and ·
overloaded for the matrices , the square brackets of the matrices overloaded in the library and used by the program) and
the type annotation : the network is a record built by a procedure with named arguments
(<code>(make-BackPropagationNetwork 'nc #(1 2 1) 'nbiter 5000 ...)</code>) , its methods are procedures , with a fixed
seed (the generator of Park and Miller is written in the program) : the results are the same at
each run. <b>make retro</b> (several minutes).</li>
<li><a href="examples/benchmarks">benchmarks/</a> : the benchmarks of Scheme+ , <b>./run-benchmarks.sh</b> , and the twelve
programs of r7rs/ , <b>r7rs/run-r7rs.sh</b> (see
<a href="#type-annotation">The type annotation</a>).</li>
</ul>
  </body>
