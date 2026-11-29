import Mathlib

/-! Smoke test: checks that the toolchain and the Mathlib cache work. -/

namespace Maths

theorem two_add_two : 2 + 2 = 4 := by norm_num

theorem sq_nonneg' (x : ℝ) : 0 ≤ x ^ 2 := by positivity

end Maths
