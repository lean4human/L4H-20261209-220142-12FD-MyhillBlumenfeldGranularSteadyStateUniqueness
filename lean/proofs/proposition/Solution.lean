-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.StatisticalMechanics.GranularCellOrderSteadyStateRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hExistsUnique
  apply D5.S3.StatisticalMechanics.GranularCellOrderSteadyStateRefutation.result
  intro C hC p q hRates Q Q' hQ hQ' hStationaryQ hStationaryQ' k hk hUpper
  obtain ⟨W, _, _, hUnique⟩ := hExistsUnique C hC p q hRates
  have hQW : Q k = W k := hUnique Q hQ hStationaryQ k hk hUpper
  have hQ'W : Q' k = W k := hUnique Q' hQ' hStationaryQ' k hk hUpper
  exact hQW.trans hQ'W.symm
