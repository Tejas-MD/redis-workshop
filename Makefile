CC ?= gcc
CFLAGS ?= -Wall -Wextra -Wno-unused-result -O2

# Your own server: write it in server.c
server: server.c
	$(CC) $(CFLAGS) -o server server.c

# The instructor's reference for the latest revealed step
reference: reference/server.c
	$(CC) $(CFLAGS) -o reference-server reference/server.c

# Fell behind? This replaces YOUR server.c with the reference.
catchup:
	cp reference/server.c server.c

clean:
	rm -f server reference-server

.PHONY: reference catchup clean
