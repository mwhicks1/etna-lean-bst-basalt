import Basalt.PBT.Property
import Bst.Gen

/-!
# Properties

Four properties of `Tree.insert`, the same slice of Etna's Rocq/Haskell BST
catalog ported first: `InsertValid`, `InsertPost`, `InsertModel` and the
metamorphic law `InsertInsert`. Each is parameterized over the generation
`strategy`, so the same property can be run against `genDirect` or
`genByInsertion`.
-/

namespace Bst
open Basalt.PBT

/-- Reference `insert` on the sorted association-list model that `Tree.toList`
is checked against. -/
def insertModel (k : Int) (v : Nat) : List (Int × Nat) → List (Int × Nat)
  | [] => [(k, v)]
  | (k', v') :: rest =>
    if k < k' then (k, v) :: (k', v') :: rest
    else if k' < k then (k', v') :: insertModel k v rest
    else (k, v) :: rest

/-- `insert` preserves the BST invariant. -/
def property_InsertValid [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k ← generate (chooseInt keyLo keyHi (by decide))
  let v ← generate (chooseNat 0 valueBound (by decide))
  assume t.isBST
  check (t.insert k v).isBST s!"t={reprStr t}, k={k}, v={v}"

/-- Looking up any key after an insert matches the direct definition of what
`insert` should have done. -/
def property_InsertPost [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k ← generate (chooseInt keyLo keyHi (by decide))
  let k' ← generate (chooseInt keyLo keyHi (by decide))
  let v ← generate (chooseNat 0 valueBound (by decide))
  assume t.isBST
  let expected := if k' == k then some v else t.find? k'
  check ((t.insert k v).find? k' == expected) s!"t={reprStr t}, k={k}, k'={k'}, v={v}"

/-- `insert` on the tree agrees with `insertModel` on its in-order list. -/
def property_InsertModel [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k ← generate (chooseInt keyLo keyHi (by decide))
  let v ← generate (chooseNat 0 valueBound (by decide))
  assume t.isBST
  check ((t.insert k v).toList == insertModel k v t.toList) s!"t={reprStr t}, k={k}, v={v}"

/-- Metamorphic law: inserting two distinct keys commutes. -/
def property_InsertInsert [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k1 ← generate (chooseInt keyLo keyHi (by decide))
  let v1 ← generate (chooseNat 0 valueBound (by decide))
  let k2 ← generate (chooseInt keyLo keyHi (by decide))
  let v2 ← generate (chooseNat 0 valueBound (by decide))
  assume t.isBST
  assume (k1 != k2)
  check (((t.insert k1 v1).insert k2 v2).toList == ((t.insert k2 v2).insert k1 v1).toList)
    s!"t={reprStr t}, k1={k1}, v1={v1}, k2={k2}, v2={v2}"

/-- Dispatch on the property name used by the `etna_bst` command line. -/
def property [Gen G] (name strategy : String) : PropM G Unit :=
  match name with
  | "InsertValid" => property_InsertValid strategy
  | "InsertPost" => property_InsertPost strategy
  | "InsertModel" => property_InsertModel strategy
  | "InsertInsert" => property_InsertInsert strategy
  | _ => check false s!"unknown property '{name}'"

end Bst
