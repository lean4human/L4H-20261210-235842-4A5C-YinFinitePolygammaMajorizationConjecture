import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let psi (p : ℕ) (k x : ℝ) : ℝ :=
    (1 / k) * Real.log ((p : ℝ) * k) -
      ∑ j ∈ Finset.range (p + 1), 1 / ((j : ℝ) * k + x)
  let polygamma (p r : ℕ) (k x : ℝ) : ℝ :=
    iteratedDeriv r (psi p k) x
  ∀ p : ℕ, 0 < p → ∀ k : ℝ, 0 < k → ∀ n : ℕ, 0 < n →
    ∀ a b : Fin n → ℕ, (∀ i, 0 < a i) → (∀ i, 0 < b i) →
      let sortDesc (v : Fin n → ℕ) : List ℝ :=
        (List.ofFn (fun i : Fin n => (v i : ℝ))).mergeSort (fun u w => decide (w ≤ u))
      let prefixSum (v : Fin n → ℕ) (j : ℕ) : ℝ := ((sortDesc v).take j).sum
      let strictlyMajorized : Prop :=
        ((∀ j < n, prefixSum a j ≤ prefixSum b j) ∧ prefixSum a n = prefixSum b n) ∧
          sortDesc a ≠ sortDesc b
      strictlyMajorized →
        let q (x : ℝ) : ℝ := (∏ i, polygamma p (a i) k x) / (∏ i, polygamma p (b i) k x)
        AntitoneOn q (Set.Ioi 0) ∧
          q '' (Set.Ioi 0) =
            Set.Ioo
              ((∏ i, (Nat.factorial (a i - 1) : ℝ)) /
                (∏ i, (Nat.factorial (b i - 1) : ℝ)))
              ((∏ i, (Nat.factorial (a i) : ℝ)) /
                (∏ i, (Nat.factorial (b i) : ℝ)))
