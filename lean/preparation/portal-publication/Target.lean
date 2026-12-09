import Mathlib

open scoped BigOperators

universe u v

/-- A group's normal subgroups are determined by their orders. -/
def DasPropertyD (G : Type*) [Group G] : Prop :=
  ∀ U V : Subgroup G, U.Normal → V.Normal → Nat.card U = Nat.card V → U = V

/-- The subset-product criterion in the direct-product clause of Das's Problem 7.3. -/
def wishpool_target_prop : Prop :=
  ∀ (ι : Type u) [Finite ι] (S : ι → Type v)
    [∀ i, Group (S i)] [∀ i, Finite (S i)] [∀ i, IsSimpleGroup (S i)],
    (∀ i, ¬ IsMulCommutative (S i)) →
      (DasPropertyD (∀ i, S i) ↔
        Function.Injective (fun J : Finset ι => ∏ j ∈ J, Nat.card (S j)))
