CC = clang
CFLAGS = -Wall -Wextra -std=c11 -pedantic

cmd: cmd.c
	$(CC) $(CFLAGS) -o cmd cmd.c

test: cmd
	./tests/run_tests.sh

clean:
	rm -f cmd
	rm -f tests/*.s tests/out_*

.PHONY: clean test
