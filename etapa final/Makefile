CC = clang
CFLAGS = -Wall -Wextra -std=c11 -pedantic

fun: fun.c
	$(CC) $(CFLAGS) -o fun fun.c

test: fun
	./tests/run_tests.sh

clean:
	rm -f fun
	rm -f tests/*.s tests/out_*

.PHONY: clean test
