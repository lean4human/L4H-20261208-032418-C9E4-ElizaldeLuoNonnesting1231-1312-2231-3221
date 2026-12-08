import Mathlib.Data.List.Range
import Mathlib.Data.Set.Card
import Mathlib.RingTheory.PowerSeries.Basic

open PowerSeries

/-- An occurrence of a normalized pattern uses increasing values in rank order
and selects a subsequence of the word. Equal ranks select the same value. -/
def ElizaldeLuoFour.occurs (pattern word : List ℕ) : Prop :=
  let k := pattern.foldr max 0
  ∃ value : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < k → value i < value (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ k → value i ∈ word) ∧
    (pattern.map value).Sublist word

/-- Nonnesting permutations of the doubled multiset with four additional forbidden patterns. -/
def ElizaldeLuoFour.avoiders (n : ℕ) : Set (List ℕ) :=
  {word | word.Perm ((List.range' 1 n).flatMap fun i => [i, i]) ∧
    ¬ ElizaldeLuoFour.occurs [1, 2, 2, 1] word ∧
    ¬ ElizaldeLuoFour.occurs [2, 1, 1, 2] word ∧
    ∀ pattern ∈ ([[1, 2, 3, 1], [1, 3, 1, 2], [2, 2, 3, 1], [3, 2, 2, 1]] : List (List ℕ)),
      ¬ ElizaldeLuoFour.occurs pattern word}

/-- The ordinary generating series, with the empty word contributing at degree zero. -/
noncomputable def ElizaldeLuoFour.series : PowerSeries ℤ :=
  PowerSeries.mk fun n => ((ElizaldeLuoFour.avoiders n).ncard : ℤ)

/-- Elizalde–Luo, §4, Table 4, fifth data row, in denominator-cleared form. -/
def wishpool_target_prop : Prop :=
  ElizaldeLuoFour.series * ((1 - 3 * X) * (1 - X - X ^ 2)) = 1 - 3 * X + 2 * X ^ 2
