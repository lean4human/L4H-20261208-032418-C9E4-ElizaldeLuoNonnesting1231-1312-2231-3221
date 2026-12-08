-- trureturing-ref: 16ce4fe3b8422b0542e46736327f4bcae9168545
import Target
import D5.S3.Combinatorics.Nonnesting.NonnestingFour

private theorem occurs_eq (pattern word : List ℕ) :
    ElizaldeLuoFour.occurs pattern word ↔
      D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs pattern word := by
  simp [ElizaldeLuoFour.occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.letters,
    D5.S3.Combinatorics.ArrowWilfDefs.Contains]

private theorem avoiders_eq (n : ℕ) :
    ElizaldeLuoFour.avoiders n =
      D5.S3.Combinatorics.Nonnesting.NonnestingDefs.avoiders n
        [[1, 2, 3, 1], [1, 3, 1, 2], [2, 2, 3, 1], [3, 2, 2, 1]] := by
  ext word
  simp only [ElizaldeLuoFour.avoiders,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.avoiders, Set.mem_ofPred_eq, occurs_eq]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, ElizaldeLuoFour.series,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.claimFour,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.gf, avoiders_eq] using
    D5.S3.Combinatorics.Nonnesting.NonnestingFour.result
