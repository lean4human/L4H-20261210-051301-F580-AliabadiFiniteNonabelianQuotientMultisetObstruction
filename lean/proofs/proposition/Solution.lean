-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.FiniteGroups.AliabadiQuotientObstruction

theorem wishpool_solution : wishpool_target_prop := by
  intro G instGroup instFintype hna
  exact @D5.S3.FiniteGroups.AliabadiQuotientObstruction.exists_obstructed_multiset G instGroup instFintype hna
