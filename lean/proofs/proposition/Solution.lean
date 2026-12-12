-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Analytic.SeriesInequalities.YinPolygammaMajorizationRefutation

open D5.S3.Analytic.SeriesInequalities.YinPolygammaMajorizationRefutation
  (claim result StrictlyMajorized Q polygamma psi)
open D5.S3.Geometry.AlphaGeometry.PositiveSimplexGeometryAndMixing (desc moreMixed prefixSum)

private theorem yin_desc_eq_target_sort {n : ℕ} (v : Fin n → ℝ) :
    desc v = (List.ofFn v).mergeSort (fun u w => decide (w ≤ u)) := by
  unfold desc
  apply congrArg (fun cmp : ℝ → ℝ → Bool => (List.ofFn v).mergeSort cmp)
  funext u w
  by_cases h : w ≤ u <;> simp [h]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hTarget
  apply result
  unfold claim
  intro p hp k hk n hn a b ha hb hMajor
  simp only [StrictlyMajorized, moreMixed, prefixSum, yin_desc_eq_target_sort] at hMajor
  unfold wishpool_target_prop at hTarget
  unfold Q polygamma psi
  exact hTarget p hp k hk n hn a b ha hb hMajor
