import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Matrix.Order

open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

/-- A positive semidefinite complex matrix of trace one. -/
def HanZhangZhangC5.DensityState (ι : Type*) [Fintype ι] [DecidableEq ι] :=
  {ρ : CStarMatrix ι ι ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- A finite convex combination of products of single-qubit density matrices. -/
def HanZhangZhangC5.IsFullySeparable {V : Type} [Fintype V] [DecidableEq V]
    (ρ : Matrix (V → Bool) (V → Bool) ℂ) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (σ : Fin k → V → HanZhangZhangC5.DensityState Bool),
    (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
      ∀ x y, ρ x y = ∑ j, (p j : ℂ) * ∏ v, (σ j v).val (x v) (y v)

/-- A finite convex combination of products across nontrivial bipartitions.
The bipartition may vary with the term. -/
def HanZhangZhangC5.IsBiseparable {V : Type} [Fintype V] [DecidableEq V]
    (ρ : Matrix (V → Bool) (V → Bool) ℂ) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (A : Fin k → Finset V)
    (σ : (j : Fin k) → HanZhangZhangC5.DensityState (A j → Bool))
    (τ : (j : Fin k) → HanZhangZhangC5.DensityState (↥((A j)ᶜ) → Bool)),
    (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
    (∀ j, (A j).Nonempty ∧ ((A j)ᶜ).Nonempty) ∧
    ∀ x y, ρ x y = ∑ j, (p j : ℂ) *
      (σ j).val (fun v => x v.val) (fun v => y v.val) *
      (τ j).val (fun v => x v.val) (fun v => y v.val)

/-- Genuine multipartite entanglement excludes biseparable decompositions. -/
def HanZhangZhangC5.IsGME {V : Type} [Fintype V] [DecidableEq V]
    (ρ : Matrix (V → Bool) (V → Bool) ℂ) : Prop :=
  ¬ HanZhangZhangC5.IsBiseparable ρ

/-- Combine bit configurations on the lost and retained qubits. -/
def HanZhangZhangC5.joinBits {V : Type} [DecidableEq V] (J : Finset V)
    (z : J → Bool) (x : {v : V // v ∉ J} → Bool) (v : V) : Bool :=
  if h : v ∈ J then z ⟨v, h⟩ else x ⟨v, h⟩

/-- Trace out the qubits in J by summing over their common basis index. -/
noncomputable def HanZhangZhangC5.partialTrace {V : Type} [Fintype V] [DecidableEq V]
    (ρ : Matrix (V → Bool) (V → Bool) ℂ) (J : Finset V) :
    Matrix ({v : V // v ∉ J} → Bool) ({v : V // v ∉ J} → Bool) ℂ :=
  fun x y => ∑ z : J → Bool,
    ρ (HanZhangZhangC5.joinBits J z x) (HanZhangZhangC5.joinBits J z y)

/-- The normalized cyclic controlled-Z amplitudes on five qubits. -/
noncomputable def HanZhangZhangC5.cycleState (x : Fin 5 → Bool) : ℂ :=
  (-1 : ℂ) ^ (∑ i : Fin 5, (x i).toNat *
    (x ⟨(i.val + 1) % 5, Nat.mod_lt _ (NeZero.pos 5)⟩).toNat) /
    (Real.sqrt (2 ^ 5) : ℂ)

/-- The five-cycle clause in Han, Zhang and Zhang, arXiv:2606.08561v1, §VIII. -/
def wishpool_target_prop : Prop :=
  let ψ := HanZhangZhangC5.cycleState
  let ρ := Matrix.vecMulVec ψ (star ψ)
  HanZhangZhangC5.IsGME ρ ∧
  (∀ J : Finset (Fin 5), J.card = 1 →
    HanZhangZhangC5.IsGME (HanZhangZhangC5.partialTrace ρ J)) ∧
  (∀ J : Finset (Fin 5), J.card = 2 →
    HanZhangZhangC5.IsFullySeparable (HanZhangZhangC5.partialTrace ρ J))
