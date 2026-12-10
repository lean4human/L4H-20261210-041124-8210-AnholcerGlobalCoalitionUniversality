import Mathlib

universe u

/-- For each vertex, a dominating set contains that vertex or a neighbor. -/
def AnholcerGlobalCoalition.Dominates {V : Type u}
    (G : SimpleGraph V) (A : Set V) : Prop :=
  ∀ v, v ∈ A ∨ ∃ w ∈ A, G.Adj v w

/-- Global domination uses the graph and its loopless complement. -/
def AnholcerGlobalCoalition.GloballyDominating {V : Type u}
    (G : SimpleGraph V) (A : Set V) : Prop :=
  AnholcerGlobalCoalition.Dominates G A ∧ AnholcerGlobalCoalition.Dominates Gᶜ A

def AnholcerGlobalCoalition.GlobalCoalition {V : Type u}
    (G : SimpleGraph V) (A B : Set V) : Prop :=
  Disjoint A B ∧
    ¬ AnholcerGlobalCoalition.GloballyDominating G A ∧
    ¬ AnholcerGlobalCoalition.GloballyDominating G B ∧
    AnholcerGlobalCoalition.GloballyDominating G (A ∪ B)

/-- Every block of the partition has a distinct partner in that partition. -/
structure AnholcerGlobalCoalition.GCPartition {V : Type u} (G : SimpleGraph V) where
  blocks : Set (Set V)
  isPartition : Setoid.IsPartition blocks
  partners : ∀ A ∈ blocks, ∃ B ∈ blocks, B ≠ A ∧
    AnholcerGlobalCoalition.GlobalCoalition G A B

/-- The vertices are the actual blocks and the edges are all global coalitions. -/
def AnholcerGlobalCoalition.graph {V : Type u}
    (G : SimpleGraph V) (π : AnholcerGlobalCoalition.GCPartition G) :
    SimpleGraph {A : Set V // A ∈ π.blocks} where
  Adj A B := AnholcerGlobalCoalition.GlobalCoalition G A.val B.val
  symm := ⟨by
    intro A B h
    exact ⟨h.1.symm, h.2.2.1, h.2.1, by
      simpa only [Set.union_comm] using h.2.2.2⟩⟩
  loopless := ⟨by
    intro A h
    exact h.2.1 (by simpa only [Set.union_self] using h.2.2.2)⟩

/-- The positive universality assertion in arXiv:2509.15386v4, Problem 58. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Finite V], 2 ≤ Nat.card V → ∀ H : SimpleGraph V,
    ∃ (W : Type) (_ : Finite W) (G : SimpleGraph W), 2 ≤ Nat.card W ∧
      ∃ π : AnholcerGlobalCoalition.GCPartition G,
        Nonempty (AnholcerGlobalCoalition.graph G π ≃g H)
