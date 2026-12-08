import Mathlib.Data.Nat.Prime.Basic

/-- `P = p ^ e` is the largest prime power at most `n`. -/
def ChungPrimePowerGap.MaxPrimePower (n P p e : ℕ) : Prop :=
  p.Prime ∧ 0 < e ∧ P = p ^ e ∧ P ≤ n ∧
    ∀ q f : ℕ, q.Prime → 0 < f → q ^ f ≤ n → q ^ f ≤ P

/-- Chung, arXiv:2612.11603v1, §5, Conjecture 5.1, p. 10. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∀ P p e : ℕ, ChungPrimePowerGap.MaxPrimePower n P p e →
      ∀ q s : ℕ, q.Prime → q ≤ n → q ≠ p → 0 < s →
        q ^ s ≤ n → n < q ^ (s + 1) → n - P < q ^ s
