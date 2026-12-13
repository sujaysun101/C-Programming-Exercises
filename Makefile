CC ?= cc
CFLAGS ?= -std=c11 -Wall -Wextra

.PHONY: all check clean
all: check

check:
	@mkdir -p build; pass=0; fail=0; \
	for f in *.c; do \
	  out="build/$$(basename "$$f" .c)"; \
	  if $(CC) $(CFLAGS) "$$f" -o "$$out" -lm 2>build/last-error.log; then echo "PASS $$f"; pass=$$((pass+1)); else echo "FAIL $$f"; fail=$$((fail+1)); fi; \
	done; echo "$$pass passed, $$fail failed"; test $$fail -eq 0

clean:
	rm -rf build
