# Erdos238.erdos_238.variants.small_c1: shorter proof

**Statement:** `Erdos238.erdos_238.variants.small_c1` (formal-conjectures `ErdosProblems/238.lean`, pinned `9097e2f9`): for every `c₂ > 0` and all small `c₁ > 0`, for large `x` there are more than `c₁ log x` consecutive primes up to `x` with every gap above `c₂`.

**Length** (`prooflen.py`): 65,535 against 69,448 on main (first solve, PR #2570); bar ≤ 65,975; 5.6% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound), 52 s and 6.1 GB against 84 s and 6.0 GB on main. Title search: only the closed first-solve PR.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos238.erdos_238.variants.small_c1`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide` (the one match is the template comment).

**What changed:** eleven unused declarations removed: the Mertens estimates `mertens1`–`mertens3` with `abs_sum_log_div_sub_log_le` and `sum_inv_filter_le`, and an unused arithmetic-progression sieve (`apCond`, `apCond_periodic`, `omega_apCond`, `apG`, `apPrimes`, `card_primes_ap_le_sieve`). Nothing else changed.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
