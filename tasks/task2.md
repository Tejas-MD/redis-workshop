# Step 2: TCP echo server

**Ticket:** our server must accept a connection on port 6379 and send back whatever it receives.

Use `socket`, `setsockopt(SO_REUSEADDR)`, `bind`, `listen`, `accept`, then `read` and `write` in a loop.

**Checkpoint:**

```bash
make && ./server
# in a second terminal:
nc localhost 6379
hello          # type this
hello          # the server sends it back
```

**Think about:** open two `nc` sessions at once. Why does the second one get no echo?
