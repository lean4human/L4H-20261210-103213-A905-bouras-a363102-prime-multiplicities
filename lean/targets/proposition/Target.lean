import Mathlib

def bourasA363102Denominator (n : ℕ) : ℕ :=
  (1 / ((List.range' 2 (n - 2)).foldr
    (fun (k : ℕ) (t : ℚ) => (k : ℚ) - ((k : ℚ) + 1) / t) (-2 : ℚ)) : ℚ).den

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, p.Prime → (∃ n : ℕ, 3 ≤ n ∧ bourasA363102Denominator n = p) →
    {n : ℕ | 3 ≤ n ∧ bourasA363102Denominator n = p}.ncard = 2 ∨
      {n : ℕ | 3 ≤ n ∧ bourasA363102Denominator n = p}.ncard = 3
