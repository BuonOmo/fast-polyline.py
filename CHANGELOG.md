## v0.4.1 (2026-12-20)

### Fix

- **docs**: correct version number

## v0.4.0 (2026-12-20)

### Feat

- METH_FASTCALL rather than METH_VARARGS
- PyMem pool instead of malloc/free
- allow any iterable

### Fix

- report correct error for high value char

## v0.3.1 (2026-12-20)

### Fix

- **ci**: use uv for pytest
- **ci**: install uv
- **ci**: use makefile to build codspeed

### Refactor

- reflect polyline-rs api changes

### Perf

- **ext**: speed up encode/decode in the C extension

## v0.3.0 (2026-10-06)

### Feat

- regenerate readme

### Fix

- avoid many leaks
- avoid leak on invalid character

## v0.2.0 (2023-07-03)

### Feat

- add tests

### Fix

- **ext**: clarify errors

### Refactor

- reorganize makefile
- rename C file
- Set doc and precision in python
- **setup**: move setup to pyproject.toml

## 0.1.0 (2023-06-25)

### Feat

- **ext**: set error messages
- **bench**: add benchmark
- **ext**: add core logic from the ruby gem
- **Makefile**: add clangd configuration
- initialize repo

### Fix

- **encode**: out of the loop, dummy

### Refactor

- **bench**: formatting and output
- **name**: switch to fast_polyline
