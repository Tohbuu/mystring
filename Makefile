CC = gcc
CFLAGS = -Wall -Wextra -Werror -pedantic -g -fsanitize=address,undefined
INC = -Iinclude

all:test

test: test/main.c src/mystring.c
	$(CC) $(CFLAGS) $(INC) $^ -o $@

clean:
    rm -f test