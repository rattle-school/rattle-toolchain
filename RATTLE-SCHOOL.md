# Rattle, already built

An unofficial build of [Rattle](https://github.com/anthropics/rattle), from [Rattle School](https://rattle.school/). Not made, endorsed or reviewed by Anthropic.

- **Source:** commit `3237c1496bb7566637d2bacf51c67d8c984d4e56`, unchanged.
- **Compiler:** `rattle/build/rattle`, SHA-256 `f33002fbf311d44a0c1d4df229dbcbed5bdb06e401a992fb12f615fdc35747e0`.
- **Runs on:** x86-64 Linux with AVX2, 16 GB of memory, GCC and Bazel 9.3.1.

We added three things to Anthropic's files: the compiler, `rattle/build/notices/` with the licenses of everything linked into it, and this file. We left out the parts of `antt/` that Rattle doesn't need: `mathlib`, `bench`, `docs`, `editors`, `fixtures` and `tools`.

Start here: https://rattle.school/download/

Rattle is an unmaintained, unaudited research preview. Don't use it in production, and only check code you trust.

Rattle is copyright 2026 Anthropic PBC, under the Apache License 2.0. See `LICENSE`, `NOTICE` and the notices that it names.
