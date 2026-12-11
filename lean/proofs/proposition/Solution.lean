-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Analytic.SeriesInequalities.YinPolygammaMajorizationRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    D5.S3.Analytic.SeriesInequalities.YinPolygammaMajorizationRefutation.claim,
    D5.S3.Analytic.SeriesInequalities.YinPolygammaMajorizationRefutation.StrictlyMajorized,
    D5.S3.Analytic.SeriesInequalities.YinPolygammaMajorizationRefutation.Q,
    D5.S3.Analytic.SeriesInequalities.YinPolygammaMajorizationRefutation.polygamma,
    D5.S3.Analytic.SeriesInequalities.YinPolygammaMajorizationRefutation.psi,
    D5.S3.Geometry.AlphaGeometry.PositiveSimplexGeometryAndMixing.moreMixed,
    D5.S3.Geometry.AlphaGeometry.PositiveSimplexGeometryAndMixing.prefixSum,
    D5.S3.Geometry.AlphaGeometry.PositiveSimplexGeometryAndMixing.desc] using
    D5.S3.Analytic.SeriesInequalities.YinPolygammaMajorizationRefutation.result
