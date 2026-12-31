# Makefile of the examples of Scheme+ for Ypsilon
# author: Damien Mattei

# make : converts the Scheme+ files of this directory (*+.scm) in output_files_directory/ (the files *-sweet+.scm ,
#        written in sweet-expressions (SRFI 110) , with sweet-infix2prefix4ypsilon , the other ones with
#        curly-infix2prefix4ypsilon) : the programs in <name>+.sps , the library (matrix-by-vectors) of
#        matrix-by-vectors+.scm in matrix-by-vectors.sls
# make sssdyna : runs SssDyna (the subset sum problem)
# make sweet   : runs example-sweet (written in sweet-expressions , SRFI 110)
# make retro   : runs the back propagation v3 (by vectors , translated from Scheme+ for Racket by the way of Guile and Chez ,
#                the library of matrices (matrix-by-vectors) , a record , a fixed seed) : the networks NOT , XOR and SINE
#                (SINE : 50000 iterations of a network 1-70-70-1) : several minutes
# Scheme+ for Ypsilon is in the directory SCHEME_PLUS_FOR_YPSILON (make there first : it writes the ypsilon to use
# in .ypsilon) :
#   make SCHEME_PLUS_FOR_YPSILON=/path/to/Scheme+/for/Ypsilon
# The benchmarks are in benchmarks/ (benchmarks/run-benchmarks.sh , benchmarks/r7rs/run-r7rs.sh).

SHELL := /bin/bash

# the directory of Scheme+ for Ypsilon
SCHEME_PLUS_FOR_YPSILON = ..
SP := $(abspath $(SCHEME_PLUS_FOR_YPSILON))

# the Ypsilon of the make of Scheme+ for Ypsilon (written in .ypsilon)
YPSILON ?= $(or $(shell cat $(SP)/.ypsilon 2>/dev/null),ypsilon)
export YPSILON

PARSER = $(SP)/curly-infix2prefix4ypsilon
SWEET_PARSER = $(SP)/sweet-infix2prefix4ypsilon
RUN = $(SP)/ypsilon+

# sub directory where the converted files are written
MODULE_DIRECTORY = output_files_directory

# the libraries of the directory (found by Ypsilon in the file of their name) ; those of Scheme+ are given by the scripts
export YPSILON_SITELIB = $(abspath $(MODULE_DIRECTORY))

# the programs (the other Scheme+ files of the directory are libraries)
RETRO = backpropagation_Nhidden_layers_matrix_v3_by_vectors4ypsilon+
PROGRAMS = SssDyna+ example-sweet+ $(RETRO)
LIBRARY = $(MODULE_DIRECTORY)/matrix-by-vectors.sls

all: $(addprefix $(MODULE_DIRECTORY)/,$(addsuffix .sps,$(PROGRAMS))) $(LIBRARY)

$(MODULE_DIRECTORY):
	mkdir $@

# an empty file after an error would stop the next calls of make
.DELETE_ON_ERROR:

# the library of the matrices : (matrix-by-vectors) in the file of its name
$(LIBRARY): matrix-by-vectors+.scm | $(MODULE_DIRECTORY)
	$(PARSER) $< > $@

# a file in sweet-expressions (the rule with the shorter stem is chosen by make)
$(MODULE_DIRECTORY)/%-sweet+.sps: %-sweet+.scm | $(MODULE_DIRECTORY)
	$(SWEET_PARSER) $< > $@

$(MODULE_DIRECTORY)/%+.sps: %+.scm | $(MODULE_DIRECTORY)
	$(PARSER) $< > $@

sssdyna: $(MODULE_DIRECTORY)/SssDyna+.sps
	$(RUN) $<

sweet: $(MODULE_DIRECTORY)/example-sweet+.sps
	$(RUN) $<

retro: $(MODULE_DIRECTORY)/$(RETRO).sps $(LIBRARY)
	$(RUN) $<

.PHONY: all sssdyna sweet retro
