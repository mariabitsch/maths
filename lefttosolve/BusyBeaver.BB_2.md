# BusyBeaver.BB_2: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been
submitted, and no PR is open on lefttosolve2.

**Statement:** `BusyBeaver.BB_2 : BB 2 = 6` from formal-conjectures
`FormalConjectures/Wikipedia/BusyBeaver.lean:79` (pinned commit `9097e2f9`).

**Proof file:** [`proofs/BusyBeaver.BB_2.lean`](proofs/BusyBeaver.BB_2.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| current proof on main (first solve, @ldy985) | 7,073 |
| this proof | **4,449** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 6,719 |

The new proof is 37% shorter, and `prooflen.py OLD NEW` prints `shorter 4449 7073`.

## Checks run (2026-11-29, cloud box with 4 cores and 15 GB)

- **Lint:** `tools/lint.py` returned `ok`.
- **Checker:** `tools/check.sh` (checker clone at `efd1bd7e5f`) returned `accepted`: *"kernel accepted; axioms within
  propext, Classical.choice, Quot.sound"*.
- **Run cost:**

  | | compile | peak RSS |
  |---|---|---|
  | this proof | 113 s | 13.0 GB |
  | proof on main | 61 s | 12.4 GB |

  About 6.5 GB of the RSS is mapped Mathlib `.olean` files. The proof on main passes the site's CI, so this one
  should too, but its memory margin is a little smaller.
- **Collision check:** a title search of lefttosolve2/open-math-agents PRs for `BusyBeaver.BB_2` found only three
  closed first-solve PRs (#134, #35775, #67195). No shorter-proof PR was open.

## Faithfulness

- The file ends in `theorem OMA.solution : type_of% @BusyBeaver.BB_2`. `check.sh` appends its statement guard
  (`example : type_of% @_root_.BusyBeaver.BB_2 := _root_.OMA.solution`), and that compiled. So the theorem proves
  the catalogue statement itself, with no restated or weakened copy.
- No upstream definition is changed or shadowed. Everything new lives in `namespace OMA`: the helper types
  `Code`/`Side`/`ACfg`, the abstract step and search, and the soundness lemmas.
- The only kernel computation is `decide +kernel` (no `native_decide`). The champion's 6-step run is checked by `rfl`.

## How it works, and what changed from the proof on main

Both proofs enumerate the 13⁴ tables of a 2-state, 2-symbol machine and use the same tape abstraction: first cell
of each side, plus a flag saying whether the rest is blank. The differences:

1. **No conjugation transfer.** The old proof turned each candidate into a machine on `Bool` and proved
   `multiStep` commutes with that map. Those lemmas were about 960 characters. Here the abstract semantics reads the
   candidate's table through the two equivalences (`conj`), and the abstraction relation `gamC` includes them. So
   soundness is proved once, directly for any `Γ`, `Λ`.
2. **Halting time from the abstraction itself.** The old proof needed the concrete 7-step simulation for halting
   machines. Here each abstract configuration carries a step budget that counts down from `s` and saturates at 0.
   A checked list says that a halting configuration only appears with budget left, and one lemma (`main`) then
   gives `multiStep … s = none` for any run that halts. The kernel tries `s = 0` (never halts) and then `s = 7`
   (halts within 7 steps) for each table.
3. **Champion in closed form.** `cm q a = some (if q && a then none else some !q, ⟨true, cond (q == a) .right .left⟩)`
   is 1RB1LB_1LA1RZ with A = `false`. Its halting number 6 comes from `haltingNumber_def` with two `rfl`s.

The abstraction was first checked in Python on all 28,561 tables (scratch work, not committed). Every table is
proved, and the largest checked list has 22 entries.

## Ideas tried for lower kernel memory (none helped)

All of these left the peak at 12.9–13.2 GB, or made it worse:
- Bool `List.all` instead of `∀ ∈` for the enumeration.
- Splitting the enumeration into two lemmas.
- Reordering tuple fields.
- Moving the code lookup into a separate function.
- Replacing the dedup search with plain layers (ran out of memory).

Profiling showed that most of the memory goes to the untrusted search (`bfs`). The proof on main runs the same kind
of search for its 13,436 tables that do not halt within 7 steps.

---
Proof written by Claude Opus 5.5 for @mariabitsch.
