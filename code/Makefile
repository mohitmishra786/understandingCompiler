# make ch04                 build and test the examples of chapter 4
# make exercise CH=04 N=2   test your answer to exercise 2 of chapter 4
# make shell                the pinned compilers, in Docker
# make listings             regenerate the assembly, inside that shell
PY ?= python3
CHAPTERS := $(sort $(patsubst ch%,%,$(wildcard ch[0-9][0-9])))

.PHONY: all shell listings check-listings exercise index test-appendix \
        $(CHAPTERS:%=ch%) $(CHAPTERS:%=test-ch%) $(CHAPTERS:%=exercises-ch%)

all: $(CHAPTERS:%=test-ch%) test-appendix

test-appendix:
	$(PY) tools/run_tests.py B

$(CHAPTERS:%=ch%): ch%: test-ch%

$(CHAPTERS:%=test-ch%): test-ch%:
	$(PY) tools/run_tests.py $*

$(CHAPTERS:%=exercises-ch%): exercises-ch%:
	$(PY) tools/run_tests.py $* --exercises

exercise:
	@test -n "$(CH)" -a -n "$(N)" || { echo "usage: make exercise CH=04 N=2"; exit 2; }
	@$(PY) tools/run_tests.py $(CH) --exercise $(N)

shell:
	docker build -t compiler-book -f docker/compilers.Dockerfile docker
	docker run --rm -it --security-opt seccomp=unconfined -v "$(CURDIR)":/code -w /code compiler-book bash

listings:
	$(PY) tools/gen_asm.py
	$(PY) tools/capture.py

check-listings:
	$(PY) tools/gen_asm.py --check
	$(PY) tools/capture.py --check

index:
	$(PY) tools/gen_index.py
