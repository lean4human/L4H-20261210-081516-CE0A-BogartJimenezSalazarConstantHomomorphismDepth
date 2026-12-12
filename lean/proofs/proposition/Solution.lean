-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.ExtremalDensity.BogartJimenezSalazarConstantDepthHom

open D5.S3.Combinatorics.ExtremalDensity.BogartJimenezSalazarConstantDepthHom

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, BogartJimenezSalazarTarget.StronglyPolynomial,
    BogartJimenezSalazarTarget.TwoLevel, BogartJimenezSalazarTarget.Numerical,
    BogartJimenezSalazarTarget.uniformDepth, BogartJimenezSalazarTarget.homCount,
    claim, StronglyPolynomial, TwoLevel, Numerical, constantDepth,
    D5.S3.Combinatorics.ExtremalDensity.ThreeClassHomomorphismLimit.homCount] using
    D5.S3.Combinatorics.ExtremalDensity.BogartJimenezSalazarConstantDepthHom.result
