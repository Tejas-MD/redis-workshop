# Build Your Own Redis

A 3-hour hands-on workshop: write a small Redis server in C, step by step, until the real `redis-cli` talks to it.

## Setup (do this before the session)

You need Linux, macOS, or Windows with WSL (Ubuntu).

```bash
sudo apt install build-essential redis-tools   # Ubuntu / WSL
# macOS: xcode-select --install && brew install redis
git clone <this repo's URL>
cd <repo folder>
```

## How today works

- Each step has a brief in `tasks/`. Only the current step's brief is here; the next one appears when we reach it.
- Write **your** code in `server.c`. Build it with `make`, run it with `./server`.
- After each step, the instructor reveals the reference solution. Get it with:

```bash
git pull
git show          # see exactly what changed in the reference
```

- The reference lives in `reference/server.c`. Pulling never touches your own `server.c`.
- Fell behind? `make catchup` copies the reference into your `server.c` (it overwrites your file).
- Real Redis must **not** be running, because our server uses the same port, 6379: `redis-cli shutdown` or `sudo service redis-server stop`.

## Steps

| Step | Brief | You build |
| --- | --- | --- |
| 2 | `tasks/task2.md` | A TCP server that echoes back what it receives |
| 3 | `tasks/task3.md` | A parser for RESP, the Redis wire protocol |
| 4 | `tasks/task4.md` | PING, ECHO, SET, GET on a hash table |
| 5 | `tasks/task5.md` | Many clients at once with `poll()` |
| 6 | `tasks/task6.md` | Keys that expire: `SET key value PX ms` |
