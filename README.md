# rattle-toolchain

[![Check the release](https://github.com/rattle-school/rattle-toolchain/actions/workflows/check.yml/badge.svg)](https://github.com/rattle-school/rattle-toolchain/actions/workflows/check.yml)

[Rattle](https://github.com/anthropics/rattle), already built for x86-64 Linux. Anthropic publishes only the source, and building it takes 4–6 hours.

From [Rattle School](https://rattle.school/), an independent project. Not made or endorsed by Anthropic.

**[Download](https://github.com/rattle-school/rattle-toolchain/releases/latest)** · [Step-by-step guide](https://rattle.school/download/) · [Starter project](https://github.com/rattle-school/rattle-starter) · [Playground in your browser](https://play.rattle.school/)

## Start

The quickest way is [rattle-starter](https://github.com/rattle-school/rattle-starter), a small project that downloads this build and proves its first program. By hand:

```bash
curl -fLO https://github.com/rattle-school/rattle-toolchain/releases/download/3237c14-1/rattle-3237c14-linux-x86_64.tar.gz
echo "f7617c3ebba78de26fa8404bbdf28a98fce983dd30350ae16591f0786d5bc47f  rattle-3237c14-linux-x86_64.tar.gz" | sha256sum -c -
tar -xzf rattle-3237c14-linux-x86_64.tar.gz
```

Then point your project's `MODULE.bazel` at it:

```starlark
bazel_dep(name = "rattle")

local_path_override(
    module_name = "rattle",
    path = "/path/to/rattle-3237c14-linux-x86_64/rattle",
)
```

You need x86-64 Linux with AVX2, 16 GB of memory, 10 GB of free disk, GCC, Git, Python 3 and Bazel 9.3.1. On a Mac with Apple silicon, [use Docker](https://rattle.school/getting-started/#on-a-mac).

## What is inside

- Anthropic's files from commit [`3237c14`](https://github.com/anthropics/rattle/tree/3237c1496bb7566637d2bacf51c67d8c984d4e56), unchanged. Parts of `antt/` that Rattle doesn't need are left out.
- The compiler, `rattle/build/rattle`. We built it from that commit with Anthropic's own `bootstrap.sh`.
- `rattle/build/notices/`: the licenses of everything linked into the compiler.
- `RATTLE-SCHOOL.md`: a short note from us.

## Check it yourself

The compiler's SHA-256 is `f33002fbf311d44a0c1d4df229dbcbed5bdb06e401a992fb12f615fdc35747e0`. Other people who built the same commit published the same hash, for example [rattle-tools](https://github.com/rattle-tools/rattle-toolchain) and [ngmisl](https://github.com/ngmisl/rattle-toolchain). If you [build it from source](https://rattle.school/getting-started/), you should get it too.

`pack.sh` makes the archive from Anthropic's source, the compiler and its notices. Every week, [a check](.github/workflows/check.yml) downloads the release, packs it again and compares the two byte for byte.

## Keep in mind

Rattle is an unmaintained, unaudited research preview. A matching hash means that nobody changed the compiler, not that it has no bugs. Don't use it in production, and only check code you trust.

If Anthropic publishes a compiler of its own, use that one.

## License

The files in this repository are under the [Apache License 2.0](LICENSE), copyright 2026 Rattle School. Rattle is copyright 2026 Anthropic PBC, under the same license. See [NOTICE](NOTICE).
