import Mathlib

open Polynomial

/-- Definition 1.1 of arXiv:2609.32077v1. -/
def BogartJimenezSalazarTarget.Numerical (g : ℚ[X]) : Prop :=
  ∀ z : ℤ, ∃ k : ℤ, g.eval (z : ℚ) = (k : ℚ)

/-- Definition 1.2. The guards distinguish the parameters where the degree is nonnegative. -/
def BogartJimenezSalazarTarget.TwoLevel
    (f : ℕ → ℚ[X]) (g : ℚ[X]) (e : ℕ → WithTop ℤ) : Prop :=
  BogartJimenezSalazarTarget.Numerical g ∧
  (∃ q₀ : ℕ, ∀ q : ℕ, q₀ ≤ q → 0 ≤ g.eval (q : ℚ)) ∧
  (∀ q : ℕ, 0 ≤ g.eval (q : ℚ) → ((-1 : ℤ) : WithTop ℤ) ≤ e q) ∧
  (∀ q : ℕ, 0 ≤ g.eval (q : ℚ) →
    f q ≠ 0 ∧ ((f q).natDegree : ℚ) = g.eval (q : ℚ)) ∧
  (∀ q : ℕ, g.eval (q : ℚ) < 0 → f q = 0 ∧ e q = ((-1 : ℤ) : WithTop ℤ)) ∧
  ∃ φ : ℕ → ℚ[X], ∀ (q : ℕ) (r : ℕ),
    0 ≤ g.eval (q : ℚ) → (r : WithTop ℤ) ≤ e q →
      (if r ≤ (f q).natDegree then (f q).coeff ((f q).natDegree - r) else 0) =
        (φ r).eval (q : ℚ)

noncomputable def BogartJimenezSalazarTarget.uniformDepth
    (g : ℚ[X]) (d : ℤ) (q : ℕ) : WithTop ℤ :=
  if 0 ≤ g.eval (q : ℚ) then (d : WithTop ℤ) else ((-1 : ℤ) : WithTop ℤ)

/-- The number of adjacency-preserving maps between finite simple graphs. -/
noncomputable def BogartJimenezSalazarTarget.homCount {a b : ℕ}
    (F : SimpleGraph (Fin a)) (G : SimpleGraph (Fin b)) : ℕ :=
  Nat.card {f : Fin a → Fin b // ∀ i j, F.Adj i j → G.Adj (f i) (f j)}

/-- Definition 3.2. A polynomial for each test graph works at every natural index. -/
def BogartJimenezSalazarTarget.StronglyPolynomial
    (v : ℕ → ℕ) (G : (q : ℕ) → SimpleGraph (Fin (v q))) : Prop :=
  ∀ (a : ℕ) (F : SimpleGraph (Fin a)), ∃ p : ℚ[X],
    ∀ q : ℕ, (BogartJimenezSalazarTarget.homCount F (G q) : ℚ) = p.eval (q : ℚ)

open BogartJimenezSalazarTarget

/-- Question 3.19 with maximal uniform integer depth. -/
def wishpool_target_prop : Prop :=
  ∃ (v w : ℕ → ℕ)
    (G : (q : ℕ) → SimpleGraph (Fin (v q)))
    (H : (n : ℕ) → SimpleGraph (Fin (w n)))
    (f : ℕ → ℚ[X]) (g : ℚ[X]) (d : ℤ),
    -1 ≤ d ∧ StronglyPolynomial v G ∧ StronglyPolynomial w H ∧
    (∀ (q : ℕ) (n : ℕ), (homCount (G q) (H n) : ℚ) = (f q).eval (n : ℚ)) ∧
    0 < g.natDegree ∧ TwoLevel f g (uniformDepth g d) ∧
    (∀ d' : ℤ, d < d' → ¬ TwoLevel f g (uniformDepth g d'))
