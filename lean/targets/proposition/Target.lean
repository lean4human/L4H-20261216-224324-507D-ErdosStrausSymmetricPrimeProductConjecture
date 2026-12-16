import Mathlib

/-- The conjecture on symmetrically indexed primes in equation (19). -/
def wishpool_target_prop : Prop :=
  let p : ℕ → ℕ := fun k => Nat.nth Nat.Prime (k - 1)
  ∃ K : ℕ, 1 ≤ K ∧ ∀ k : ℕ, K ≤ k →
    ∃ i : ℕ, 0 < i ∧ i < k ∧ (p k) ^ 2 < p (k - i) * p (k + i)
