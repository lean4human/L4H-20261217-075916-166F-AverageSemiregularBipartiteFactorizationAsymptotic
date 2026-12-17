import Mathlib

open Filter
open scoped BigOperators Topology

/-- Count the labelled supports with the prescribed total degrees. -/
noncomputable def HasheminezhadMcKayAverage.supportCount (m n a b : ℕ) : ℕ :=
  Nat.card { edge : Fin m → Fin n → Bool //
    (∀ row : Fin m, (Finset.univ.filter fun col : Fin n => edge row col = true).card = a) ∧
    (∀ col : Fin n, (Finset.univ.filter fun row : Fin m => edge row col = true).card = b) }

/-- A named color records its spanning factor. The residual color marks absent edges. -/
noncomputable def HasheminezhadMcKayAverage.coloringCount
    (m n k : ℕ) (a b : Fin k → ℕ) : ℕ :=
  Nat.card { color : Fin m → Fin n → Option (Fin k) //
    (∀ (row : Fin m) (i : Fin k),
      (Finset.univ.filter fun col : Fin n => color row col = some i).card = a i) ∧
    (∀ (col : Fin n) (i : Fin k),
      (Finset.univ.filter fun row : Fin m => color row col = some i).card = b i) }

noncomputable def HasheminezhadMcKayAverage.averageCount
    (m n k : ℕ) (a b : Fin k → ℕ) : ℝ :=
  (HasheminezhadMcKayAverage.coloringCount m n k a b : ℝ) /
    (HasheminezhadMcKayAverage.supportCount m n (∑ i, a i) (∑ i, b i) : ℝ)

noncomputable def HasheminezhadMcKayAverage.normalizer
    (m n k : ℕ) (a b : Fin k → ℕ) : ℝ :=
  let totalA : ℕ := ∑ i, a i
  let totalB : ℕ := ∑ i, b i
  let leftMultinomial : ℝ := (totalA.factorial : ℝ) / (∏ i, ((a i).factorial : ℝ))
  let rightMultinomial : ℝ := (totalB.factorial : ℝ) / (∏ i, ((b i).factorial : ℝ))
  let edgeMultinomial : ℝ :=
    ((m * totalA).factorial : ℝ) / (∏ i, ((m * a i).factorial : ℝ))
  (leftMultinomial ^ m * rightMultinomial ^ n / edgeMultinomial) *
    Real.rpow (1 - 1 / (m : ℝ)) (((k : ℝ) - 1) * ((m : ℝ) - 1) / 2)

/-- Hasheminezhad and McKay, Conjecture 1.4. -/
def wishpool_target_prop : Prop :=
  ∀ (m k : ℕ → ℕ) (a b : (n : ℕ) → Fin (k n) → ℕ),
    (∀ᶠ n in atTop,
      2 ≤ m n ∧ m n ≤ n ∧ 1 ≤ k n ∧
      (∀ i : Fin (k n), 0 < a n i ∧ m n * a n i = n * b n i) ∧
      (∑ i, a n i) ≤ n) →
    Tendsto (fun n : ℕ => (k n : ℝ) / (m n : ℝ)) atTop (𝓝 0) →
    Tendsto (fun n : ℕ =>
      HasheminezhadMcKayAverage.averageCount (m n) n (k n) (a n) (b n) /
        HasheminezhadMcKayAverage.normalizer (m n) n (k n) (a n) (b n))
      atTop (𝓝 1)
