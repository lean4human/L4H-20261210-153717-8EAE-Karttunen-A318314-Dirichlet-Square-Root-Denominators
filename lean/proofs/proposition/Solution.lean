-- trureturing-ref: 136bdc9db7bfd05ec3a2038ae5a19054cc48646d
import Target
import D5.S3.Arith.DirichletRoots.OeisA318314

open D5.S3.Arith.DirichletRoots.OeisA318314

private theorem KarttunenBridge.halving (e : ℕ) :
    a318314HalvingSum e = halvingSum e := by
  induction e using Nat.strong_induction_on with
  | h e ih =>
    rw [a318314HalvingSum, halvingSum]
    by_cases he : e = 0
    · simp [he]
    · simp only [he, dite_false]
      rw [ih (e / 2) (Nat.div_lt_self (Nat.pos_of_ne_zero he) (by decide))]

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨f, ?_⟩
  simpa only [WholeBlock, a, SourceSpec, oddUnitaryCount,
    D5.S3.Arith.DirichletRoots.OeisA318314.interior, twoPart, auxiliary,
    binaryWeight, a318314SourceSpec, a318314OddUnitaryCount, a318314Interior,
    a318314TwoPart, a318314Auxiliary, a318314BinaryWeight, KarttunenBridge.halving]
    using whole_block
