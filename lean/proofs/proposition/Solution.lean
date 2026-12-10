-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Geometry.FiniteGeometry.CrupiFicarra52

theorem wishpool_solution : wishpool_target_prop := by
  intro F _ _ hq
  obtain ⟨hmaximum, hlarge⟩ := D5.S3.Geometry.FiniteGeometry.CrupiFicarra52.result (F := F) hq
  obtain ⟨B, hblocking, hrInfinity, hcard⟩ := hmaximum.1
  refine ⟨B, hblocking, hrInfinity, ?_⟩
  rw [hcard]
  exact hlarge
