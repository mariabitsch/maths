# maths
Lean 4 proofs, built with Lake on top of Mathlib.

## Versions

Pinned to exactly what [google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures)
uses at commit `9097e2f90e66`: Lean `v4.33.1` and Mathlib `v4.33.1`
(`0df444a3`). So any statement or proof here also type-checks there.

## Build

```sh
lake exe cache get   # downloads prebuilt Mathlib (~7.5 GB in .lake), skip compiling it
lake build
```

`Maths/Basic.lean` is a smoke test that imports all of Mathlib.

Mathlib is required by git URL instead of `scope`, so Lake doesn't have to
reach reservoir.lean-lang.org.
