-- trureturing-ref: 63185f022feaf2e0fd83ec4ad53ca657f4ea77f2
import Target
import D5.S3.Combinatorics.MotzkinHankel.CiglerMotzkinHankel

open D5.S3.Combinatorics.MotzkinHankel

private theorem ciglerBoundaryHankel_motzkin_eq (n k : ℕ) :
    CiglerBoundaryHankel.motzkin n k = CiglerMotzkinHankelDefs.motzkin n k := by
  induction n generalizing k with
  | zero => simp only [CiglerBoundaryHankel.motzkin, CiglerMotzkinHankelDefs.motzkin]
  | succ n ih =>
    simp only [CiglerBoundaryHankel.motzkin, CiglerMotzkinHankelDefs.motzkin,
      CiglerBoundaryHankel.tVar, CiglerMotzkinHankelDefs.tVar,
      CiglerBoundaryHankel.sVar, CiglerMotzkinHankelDefs.sVar, ih]

private theorem ciglerBoundaryHankel_lucas_eq (r : ℕ) :
    CiglerBoundaryHankel.lucas r = CiglerMotzkinHankelDefs.lucas r := by
  refine Nat.twoStepInduction ?_ ?_ ?_ r
  · simp only [CiglerBoundaryHankel.lucas, CiglerMotzkinHankelDefs.lucas]
  · simp only [CiglerBoundaryHankel.lucas, CiglerMotzkinHankelDefs.lucas,
      CiglerBoundaryHankel.tVar, CiglerMotzkinHankelDefs.tVar]
  · intro j hj hj1
    simp only [CiglerBoundaryHankel.lucas, CiglerMotzkinHankelDefs.lucas,
      CiglerBoundaryHankel.tVar, CiglerMotzkinHankelDefs.tVar, hj, hj1]

private theorem ciglerBoundaryHankel_det_eq :
    CiglerBoundaryHankel.hankelDet = CiglerMotzkinHankelDefs.hankelDet := by
  funext m n
  simp only [CiglerBoundaryHankel.hankelDet, CiglerMotzkinHankelDefs.hankelDet,
    ciglerBoundaryHankel_motzkin_eq]

private theorem ciglerBoundaryHankel_equiv :
    wishpool_target_prop ↔ CiglerMotzkinHankelDefs.claim := by
  simp only [wishpool_target_prop, CiglerMotzkinHankelDefs.claim,
    ciglerBoundaryHankel_det_eq,
    CiglerBoundaryHankel.denominator, CiglerMotzkinHankelDefs.denominator,
    CiglerBoundaryHankel.factorA, CiglerMotzkinHankelDefs.factorA,
    ciglerBoundaryHankel_lucas_eq]

theorem wishpool_solution : wishpool_target_prop :=
  ciglerBoundaryHankel_equiv.mpr CiglerMotzkinHankel.result
