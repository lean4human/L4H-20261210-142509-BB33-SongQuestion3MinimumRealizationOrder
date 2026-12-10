import Mathlib

open Matrix
open scoped Matrix.Norms.L2Operator

/-- Normalized times are real numbers modulo the integers. -/
abbrev SongQuestion3.TimeCircle := AddCircle (1 : ℝ)

/-- The input to Question 3, with condition (iv) evaluated on real lifts. -/
def SongQuestion3.Admissible (Λ : Set SongQuestion3.TimeCircle) : Prop :=
  Λ.Finite ∧ 0 ∈ Λ ∧
    ∀ x y : ℝ, (x : SongQuestion3.TimeCircle) ∈ Λ → (y : SongQuestion3.TimeCircle) ∈ Λ →
      ∃ q : ℚ, Real.cos (2 * Real.pi * (x - y)) = (q : ℝ)

/-- The underlying undirected graph of a Hermitian adjacency matrix. -/
def SongQuestion3.underlyingGraph {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ)
    (diagonalZero : ∀ a, H a a = 0) : SimpleGraph (Fin n) where
  Adj a b := H a b ≠ 0 ∨ H b a ≠ 0
  symm := ⟨fun _ _ h => h.symm⟩
  loopless := ⟨by
    intro a ha
    exact ha.elim (fun h => h (diagonalZero a)) (fun h => h (diagonalZero a))⟩

/-- Eigenvalues whose eigenspaces have nonzero projection of the state at a. -/
def SongQuestion3.support {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) (a : Fin n) : Set ℝ :=
  {θ | ∃ w : Fin n → ℂ, H *ᵥ w = (θ : ℂ) • w ∧ w a ≠ 0}

/-- The evolution uses the Hermitian adjacency matrix of the mixed graph. -/
noncomputable def SongQuestion3.walk {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) (t : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  NormedSpace.exp (t • ((-Complex.I) • H))

/-- The column at a reaches the coordinate line of b with unit phase. -/
def SongQuestion3.transfers {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) (t : ℝ)
    (a b : Fin n) : Prop :=
  ‖SongQuestion3.walk H t b a‖ = 1

/-- All transfers from the chosen source contribute residues. -/
def SongQuestion3.normalizedTimes {n : ℕ} (H : Matrix (Fin n) (Fin n) ℂ) (a : Fin n)
    (T : ℝ) : Set SongQuestion3.TimeCircle :=
  {r | ∃ t : ℝ, (∃ b : Fin n, SongQuestion3.transfers H t a b) ∧
    ((t / T : ℝ) : SongQuestion3.TimeCircle) = r}

/-- A connected finite simple unweighted mixed graph of order n realizes Λ
    at a nonstationary source with minimum positive return period T. -/
def SongQuestion3.RealizableAtOrder (Λ : Set SongQuestion3.TimeCircle) (n : ℕ) : Prop :=
  ∃ (H : Matrix (Fin n) (Fin n) ℂ) (diagonalZero : ∀ a, H a a = 0)
      (a : Fin n) (T : ℝ),
    H.IsHermitian ∧
    (∀ b c, H b c = 0 ∨ H b c = 1 ∨ H b c = Complex.I ∨ H b c = -Complex.I) ∧
    (SongQuestion3.underlyingGraph H diagonalZero).Connected ∧
    (∃ θ ∈ SongQuestion3.support H a, ∃ η ∈ SongQuestion3.support H a, θ ≠ η) ∧
    IsLeast {t : ℝ | 0 < t ∧ SongQuestion3.transfers H t a a} T ∧
    Λ = SongQuestion3.normalizedTimes H a T

/-- A time residue is coded by a fraction for one plus its cosine and a
    Boolean that records whether its sine is nonnegative. -/
abbrev SongQuestion3.TimeCode := ℕ × ℕ × Bool

def SongQuestion3.decode (codes : List SongQuestion3.TimeCode) : Set SongQuestion3.TimeCircle :=
  {r | ∃ (x : ℝ) (p q : ℕ) (b : Bool), (p, q, b) ∈ codes ∧ 0 < q ∧
    (x : SongQuestion3.TimeCircle) = r ∧
    Real.cos (2 * Real.pi * x) + 1 = (p : ℝ) / (q : ℝ) ∧
    (b = true ↔ 0 ≤ Real.sin (2 * Real.pi * x))}

/-- The claimed order is attained and every smaller graph order is excluded. -/
def SongQuestion3.IsMinimumOrder (Λ : Set SongQuestion3.TimeCircle) (n : ℕ) : Prop :=
  SongQuestion3.RealizableAtOrder Λ n ∧
    ∀ m : ℕ, m < n → ¬ SongQuestion3.RealizableAtOrder Λ m

/-- A uniform effective answer to the first sentence of Song's Question 3. -/
def wishpool_target_prop : Prop :=
  ∃ minimumOrder : List SongQuestion3.TimeCode → ℕ,
    Computable minimumOrder ∧
    ∀ codes : List SongQuestion3.TimeCode,
      SongQuestion3.Admissible (SongQuestion3.decode codes) →
        SongQuestion3.IsMinimumOrder (SongQuestion3.decode codes) (minimumOrder codes)
