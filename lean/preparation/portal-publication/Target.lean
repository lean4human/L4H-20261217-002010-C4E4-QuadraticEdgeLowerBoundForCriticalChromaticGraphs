import Mathlib

/-- The chromatic number is exactly `k`, and deleting one edge permits a coloring
with `k - 1` colors. Deletion retains the entire vertex set. -/
private def edgeCriticalOfChromaticNumber {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ) : Prop :=
  G.Colorable k ∧ ¬ G.Colorable (k - 1) ∧
    ∀ e ∈ G.edgeSet, (G.deleteEdges {e}).Colorable (k - 1)

/-- Maximum edge count at order `n`. The set is nonempty for `n ≥ k` and `k ≥ 4`
by padding a clique with isolated vertices. -/
private noncomputable def maxEdges (k n : ℕ) : ℕ :=
  sSup {m : ℕ | ∃ G : SimpleGraph (Fin n),
    edgeCriticalOfChromaticNumber G k ∧ G.edgeSet.ncard = m}

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 4 ≤ k →
    ∃ c : ℝ, 0 < c ∧
      ∃ N : ℕ, k ≤ N ∧
        ∀ n : ℕ, N ≤ n → c * (n : ℝ) ^ 2 ≤ (maxEdges k n : ℝ)
