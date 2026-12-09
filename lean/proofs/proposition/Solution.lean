-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.FiniteGroups.NormalSubgroupOrders.SimpleProduct

theorem wishpool_solution : wishpool_target_prop := by
  intro ι finiteIndex S groups finiteFactors simpleFactors nonabelian
  exact D5.S3.FiniteGroups.NormalSubgroupOrders.propertyD_pi_iff_subset_order_injective S nonabelian
