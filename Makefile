# Scheme+ for Ypsilon
#
# make       : checks Ypsilon and loads all the libraries of Scheme+ : Ypsilon compiles a library when it is loaded for the first time
#              and keeps it , the ones of the parsers in compiled/parsers , the ones of the programs in compiled/programs ; a library that
#              is changed is compiled again by itself
# make test  : the tests (tests/run-tests.sh) : each test converted , then run ; then the test suite of the sweet-expression
#              reader ; the known differences of Ypsilon are counted apart (tests/ypsilon-differences.scm)
# make examples : converts the examples (examples/Makefile)
# make clean : removes what make , the tests and the examples wrote
#
# A program in Scheme+ (curly infix) is converted by the parser (SRFI 105) , a script that runs ypsilon :
#   ./curly-infix2prefix4ypsilon program+.scm > program.sps
# and a program in sweet-expressions (SRFI 110) by ./sweet-infix2prefix4ypsilon program-sweet+.scm > program.sps
# A converted program is run by :
#   ./ypsilon+ program.sps
#
# YPSILON is the Ypsilon to use , version 2.0.9 or later (make YPSILON=/path/to/ypsilon) : by default the one of the previous make
# (written in .ypsilon , where all the scripts find it) , else ypsilon

YPSILON ?= $(or $(shell cat .ypsilon 2>/dev/null),ypsilon)
unexport YPSILON

all: .ypsilon
	@mkdir -p compiled/parsers compiled/programs
	@echo "the libraries of the parsers , in compiled/parsers"
	@for p in curly sweet; do ./$$p-infix2prefix4ypsilon --help > /dev/null || exit 1; done
	@echo "the libraries of the programs , in compiled/programs"
	@./ypsilon+ tools/all-libraries.sps < /dev/null

# the version checked , then the full path of YPSILON , for the next make and the scripts
.ypsilon: FORCE
	@tools/find-ypsilon.sh $(YPSILON)

test: all
	tests/run-tests.sh

examples: all
	$(MAKE) -C examples

clean:
	rm -rf compiled tests/.out examples/output_files_directory examples/benchmarks/.bench examples/benchmarks/r7rs/.bench
	rm -f .ypsilon

FORCE:

.PHONY: all test examples clean FORCE
