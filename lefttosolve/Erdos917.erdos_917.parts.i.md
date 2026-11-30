# Erdos917.erdos_917.parts.i: shorter proof

**Statement:** `Erdos917.erdos_917.parts.i` from formal-conjectures `FormalConjectures/ErdosProblems/917.lean`
(pinned commit `9097e2f9`): for each `k ≥ 4` there is `c > 0` with `f_k(n) ≥ c n²` for large `n`, where `f_k(n)` is the
most edges of a `k`-critical graph on `n` vertices (Toft 1970).

**Proof file:** [`proofs/Erdos917.erdos_917.parts.i.lean`](proofs/Erdos917.erdos_917.parts.i.lean)

## Length

| | characters |
|---|---|
| current proof on main (first solve, PR #1175) | 48,858 |
| this proof | **46,044** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 46,415 |

5.8% shorter; `prooflen.py OLD NEW` prints `shorter 46044 48858`.

## Checks run (2026-11-30, Maria's Mac)

- `tools/check.sh` returned `accepted` (kernel accepted; axioms within propext, Classical.choice, Quot.sound).
  64 s and 6.3 GB, against 70 s and 6.3 GB for the proof on main.
- Title search: only the closed first-solve PR #1175.

## Faithfulness

The file ends in `theorem OMA.solution : type_of% @Erdos917.erdos_917.parts.i`; the checker's statement guard compiled.
No upstream definition is changed. No `sorry`, `axiom` or `native_decide`.

## What changed

1. Four unused lemmas are gone: `oddCycle_critical`, `oddCycle_ncard_edges`, `oddCycle_degree` and `cyc_nxt`. The odd
   cycle's criticality is never used, because the construction is built from Toft's graph.
2. A new `cyc_orient` lemma orients a cycle edge once. `toftRaw_del_A` and `toftRaw_del_D` both repeated that step.
3. `toftEquiv.left_inv` passes the needed inequalities straight to `simp`.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
