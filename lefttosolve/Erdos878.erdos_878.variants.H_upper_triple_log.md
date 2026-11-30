# Erdos878.erdos_878.variants.H_upper_triple_log: shorter proof

**Statement:** `Erdos878.erdos_878.variants.H_upper_triple_log` (formal-conjectures `ErdosProblems/878.lean`, pinned `9097e2f9`): H(x) = ∑_{n<x} f(n)/n ≪ x log log log x (Erdős).

**Length** (`prooflen.py`): 21,470 against 22,731 on main (first solve); bar ≤ 21,594; 5.5% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id. Submitted as lefttosolve2/open-math-agents#147159 (the PR call returned HTTP 502, but the PR was created).

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos878.erdos_878.variants.H_upper_triple_log`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** A mechanical golf only: `import Mathlib` instead of three module imports, the redundant `Real.`/`Finset.` prefixes dropped (both namespaces were already open; `Real.pi` stays because `Filter.pi` is open too), and the `private` modifiers removed. The mathematics and proof steps are the record's.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
