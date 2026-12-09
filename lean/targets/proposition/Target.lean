import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Intervals

open scoped BigOperators

/-- Cell-order processes with maximum order C. Each pair is counted once. -/
def MyhillBlumenfeld.J (C : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.Icc 3 C).product (Finset.Icc 3 C)).filter
    (fun a => a.1 ≤ a.2 ∧ a.1 + a.2 - 2 ≤ C)

noncomputable def MyhillBlumenfeld.delta (i j : ℕ) : ℝ :=
  if i = j then 1 else 0

noncomputable def MyhillBlumenfeld.flux
    (p q : ℕ → ℕ → ℝ)
    (Q : ℕ → ℝ)
    (i j : ℕ) : ℝ :=
  p (min i j) (max i j) * Q i * Q j
    - q (min i j) (max i j) * Q (i + j - 2)

noncomputable def MyhillBlumenfeld.rhs
    (C : ℕ)
    (p q : ℕ → ℕ → ℝ)
    (Q : ℕ → ℝ)
    (k : ℕ) : ℝ :=
  (1 / 2 : ℝ) *
      (∑ i ∈ Finset.Icc 3 (k - 1),
        MyhillBlumenfeld.flux p q Q i (k - i + 2) *
          (1 + MyhillBlumenfeld.delta i (k - i + 2)))
    - (∑ i ∈ Finset.Icc (k + 1) C,
        MyhillBlumenfeld.flux p q Q k (i - k + 2) *
          (1 + MyhillBlumenfeld.delta i (2 * k - 2)))
    + Q k * (∑ a ∈ MyhillBlumenfeld.J C, MyhillBlumenfeld.flux p q Q a.1 a.2)

def MyhillBlumenfeld.PositiveRates
    (C : ℕ)
    (p q : ℕ → ℕ → ℝ) : Prop :=
  ∀ a ∈ MyhillBlumenfeld.J C, 0 < p a.1 a.2 ∧ 0 < q a.1 a.2

def MyhillBlumenfeld.Physical (C : ℕ) (Q : ℕ → ℝ) : Prop :=
  (∀ k : ℕ, 3 ≤ k → k ≤ C → 0 < Q k) ∧
    (∑ k ∈ Finset.Icc 3 C, Q k) = 1

def MyhillBlumenfeld.Stationary
    (C : ℕ)
    (p q : ℕ → ℕ → ℝ)
    (Q : ℕ → ℝ) : Prop :=
  ∀ k : ℕ, 3 ≤ k → k ≤ C → MyhillBlumenfeld.rhs C p q Q k = 0

/-- The conjecture in §I.D, with existence and uniqueness on the physical cell orders. -/
def wishpool_target_prop : Prop :=
  ∀ C : ℕ, 3 ≤ C →
    ∀ p q : ℕ → ℕ → ℝ,
      MyhillBlumenfeld.PositiveRates C p q →
      ∃ Q : ℕ → ℝ,
        MyhillBlumenfeld.Physical C Q ∧
        MyhillBlumenfeld.Stationary C p q Q ∧
        ∀ Q' : ℕ → ℝ,
          MyhillBlumenfeld.Physical C Q' →
          MyhillBlumenfeld.Stationary C p q Q' →
          ∀ k : ℕ, 3 ≤ k → k ≤ C → Q' k = Q k
