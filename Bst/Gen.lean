import Basalt.Combinators
import Bst.Impl

/-!
# Generators

Two strategies for producing a `Bst.Tree`, matching the two generation styles
compared in Etna's Rocq/Haskell BST workloads:

* `genDirect` builds the tree directly, narrowing the key range on each
  recursive call so every node it inserts already lies strictly between its
  ancestors.
* `genByInsertion` instead draws a plain list of `(key, value)` pairs and
  folds `Tree.insert` over them — a simpler generator, but one that spends
  draws on keys that get overwritten by a later pair with the same key.
-/

namespace Bst
open Basalt.PBT

/-- Upper bound (inclusive) on generated values. -/
def valueBound : Nat := 99

/-- The key range every generator and property in this workload draws from. -/
def keyLo : Int := -20
def keyHi : Int := 20

/-- Build a tree directly: each recursive call narrows the key range so every
value it draws already lies strictly between its ancestors. -/
def Tree.genDirect [Gen G] (lo hi : Int) : G Tree := do
  if h : lo > hi then
    return .leaf
  else
    frequency! [
      (1, fun () => pure .leaf),
      (1, fun () => do
        let k ← chooseInt lo hi (by omega)
        let v ← chooseNat 0 valueBound (by omega)
        let l ← Tree.genDirect lo (k - 1)
        let r ← Tree.genDirect (k + 1) hi
        return .node l k v r)
    ] (by simp)
partial_fixpoint

/-- Build a tree by inserting a random list of `(key, value)` pairs one at a
time, through `Tree.insert` itself. -/
def Tree.genByInsertion [Gen G] (lo hi : Int) (h : lo ≤ hi := by gen_side_condition) : G Tree := do
  let kvs ← listOf (do
    let k ← chooseInt lo hi h
    let v ← chooseNat 0 valueBound (by omega)
    pure (k, v))
  pure (kvs.foldl (fun t (k, v) => t.insert k v) .leaf)

/-- Dispatch on the strategy name used by the `etna_bst` command line. -/
def Tree.gen [Gen G] (strategy : String) : G Tree :=
  if strategy == "byInsertion" then
    Tree.genByInsertion keyLo keyHi
  else
    Tree.genDirect keyLo keyHi

end Bst
