-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Graph.Domination.GlobalCoalitionUniversality

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Combinatorics.Graph.Domination.GlobalCoalitionUniversality.result
  intro V finiteV orderV H
  obtain ⟨W, finiteW, G, orderW, partition, realization⟩ := @h V finiteV orderV H
  let upstreamPartition :
      D5.S3.Combinatorics.Graph.Domination.GlobalCoalitionUniversality.GCPartition G :=
    ⟨partition.blocks, partition.isPartition, partition.partners⟩
  exact ⟨W, finiteW, G, orderW, upstreamPartition, realization⟩
