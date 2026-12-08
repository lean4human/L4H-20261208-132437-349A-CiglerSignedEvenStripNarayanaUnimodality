import Mathlib.Algebra.Polynomial.Basic

open Polynomial

/-- The height after the first `k` steps of `p`. -/
def CiglerSignedEvenStrip.heightAfter (p : List Bool) (k : ℕ) : ℤ :=
  ((p.take k).map fun b => if b then (1 : ℤ) else -1).sum

open CiglerSignedEvenStrip

/-- `p` is a Dyck path in the strip `0 ≤ y ≤ h`: every prefix height lies in `[0, h]` and the
    path ends at height `0`. -/
def CiglerSignedEvenStrip.IsStripDyck (h : ℕ) (p : List Bool) : Prop :=
  (∀ k ≤ p.length, 0 ≤ heightAfter p k ∧ heightAfter p k ≤ h) ∧ heightAfter p p.length = 0

/-- The weight of `p`: the product, over its down-steps, of `τ` at the height reached. -/
noncomputable def CiglerSignedEvenStrip.weight (τ : ℕ → ℤ[X]) (p : List Bool) : ℤ[X] :=
  ((List.range p.length).map fun i =>
    if p.getD i true then 1 else τ (heightAfter p (i + 1)).toNat).prod

open Classical in
/-- The weighted sum of the Dyck paths of semilength `n` in the strip of height `h`. -/
noncomputable def CiglerSignedEvenStrip.stripSum (τ : ℕ → ℤ[X]) (h n : ℕ) : ℤ[X] :=
  ∑ f : Fin (2 * n) → Bool, if IsStripDyck h (List.ofFn f) then weight τ (List.ofFn f) else 0

/-- The `q = -1` weights `τ = (1, t, -1, -t, 1, t, -1, -t, …)`. -/
noncomputable def CiglerSignedEvenStrip.tauMinus (k : ℕ) : ℤ[X] :=
  if k % 4 = 0 then 1 else if k % 4 = 1 then X else if k % 4 = 2 then -1 else -X

/-- The coefficient at index `j` in the row of `c_{n+1}^{(2m)}`. -/
noncomputable def CiglerSignedEvenStrip.rowCoeff (m n j : ℕ) : ℤ :=
  (stripSum tauMinus (2 * m) (n + 1)).coeff j

/-- Weak unimodality on the full row indexed from zero through `n`. -/
def CiglerSignedEvenStrip.RowUnimodal (a : ℕ → ℤ) (n : ℕ) : Prop :=
  ∃ p : ℕ, p ≤ n ∧
    (∀ j : ℕ, j < p → a j ≤ a (j + 1)) ∧
    (∀ j : ℕ, p ≤ j → j < n → a (j + 1) ≤ a j)

/-- Signed row unimodality suggested in Cigler, arXiv:2608.03363v2, §4, p. 20. -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 1 ≤ m → RowUnimodal (rowCoeff m n) n
