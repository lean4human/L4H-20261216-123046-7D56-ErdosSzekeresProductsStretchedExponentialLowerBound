import Target
import ErdosSzekeres.UpperConstruction

private theorem supNorm_eq_productMax {n : ℕ} (a : Fin n → ℕ) :
    OMA.S_erdos_256.supNorm a = erdosSzekeresProductMax a := by
  unfold OMA.S_erdos_256.supNorm erdosSzekeresProductMax
  change sSup (Set.range _) = sSup _
  congr 1
  ext r
  constructor
  · rintro ⟨⟨z, hz⟩, rfl⟩
    exact ⟨z, by simpa [Metric.mem_sphere, dist_zero_right] using hz, rfl⟩
  · rintro ⟨z, hz, rfl⟩
    exact ⟨⟨z, by simpa [Metric.mem_sphere, dist_zero_right] using hz⟩, rfl⟩

private theorem threshold_eq_upstream (n : ℕ) :
    OMA.S_erdos_256.f n = erdosSzekeresThreshold n := by
  unfold OMA.S_erdos_256.f erdosSzekeresThreshold
  change sInf (Set.range _) = sInf _
  congr 1
  ext r
  constructor
  · rintro ⟨⟨a, ha, hm⟩, rfl⟩
    exact ⟨a, ha, hm, supNorm_eq_productMax a⟩
  · rintro ⟨a, ha, hm, rfl⟩
    exact ⟨⟨a, ha, hm⟩, supNorm_eq_productMax a⟩

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨δ, hδ, N, hN⟩
  apply Erdos256Disproof.erdos_256_disproof
  refine ⟨δ, hδ, 1, one_pos, ?_⟩
  filter_upwards [Filter.eventually_gt_atTop N] with n hn
  rw [threshold_eq_upstream, one_mul]
  have h := hN n hn
  exact le_of_lt (by simpa only [Real.log_exp] using
    (Real.log_lt_log (Real.exp_pos ((n : ℝ) ^ δ)) h))
