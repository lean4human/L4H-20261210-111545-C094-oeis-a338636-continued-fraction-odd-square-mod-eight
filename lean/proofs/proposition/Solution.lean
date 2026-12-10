-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.ContinuedFractionOddSquare

open PowerSeries
open D5.S1.Recurrence.Residue.ContinuedFractionOddSquare

private theorem a338636FiniteTail_eq (A : PowerSeries ℤ) (j d : ℕ) :
    a338636FiniteTail A j d = finiteTail A j d := by
  induction d generalizing j with
  | zero => simp only [a338636FiniteTail, finiteTail]
  | succ d ih => simp only [a338636FiniteTail, finiteTail, ih]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨generatingSeries, ⟨generating_equation.1, ?_⟩, ?_, ?_⟩
  · intro d n hn
    simpa only [a338636FiniteTail_eq] using generating_equation.2.2 d n hn
  · intro B hB
    apply generating_unique B hB.1
    intro d n hn
    simpa only [a338636FiniteTail_eq] using hB.2 d n hn
  · intro n hn
    simpa only [generatingSeries, coeff_mk] using hanna_conjecture n hn
