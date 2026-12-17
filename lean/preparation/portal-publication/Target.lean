import Mathlib

noncomputable def erdos558RamseyNumber (k s t : ℕ) : ℕ :=
  sInf {n : ℕ |
    ∀ coloring : SimpleGraph.TopEdgeLabeling (Fin n) (Fin k),
      ∃ color : Fin k,
        (SimpleGraph.completeBipartiteGraph (Fin s) (Fin t)).IsContained
          (coloring.labelGraph color)}

def wishpool_target_prop : Prop :=
  Filter.Tendsto
    (fun k : ℕ => (erdos558RamseyNumber k 3 3 : ℝ) / (k : ℝ) ^ (3 : ℕ))
    Filter.atTop (nhds (1 : ℝ))
