import Basalt.PBT.Property
import Bst.Gen

/-!
The nine model-level properties (`*Valid`/`*Post`/`*Model` per operation)
are the same "How to Specify It!" catalog `Bst/Impl.lean` transcribes (see
its own header). The eight cross-operation metamorphic laws below
(`InsertInsert` .. `UnionUnionAssoc`) are not a byte-for-byte copy of that
source's own `Spec.v` -- it wasn't available, only `docs/workloads/bst.md`'s
prose description of what each law checks -- so each is a reconstruction,
following the same "real composite operation vs. composite list model"
recipe the Valid/Post/Model trio already uses.
-/

namespace Bst
open Basalt.PBT

def insertModel (k v : Nat) : List (Nat × Nat) → List (Nat × Nat)
  | [] => [(k, v)]
  | (k', v') :: rest =>
    if k < k' then (k, v) :: (k', v') :: rest
    else if k' < k then (k', v') :: insertModel k v rest
    else (k, v) :: rest

def deleteModel (k : Nat) : List (Nat × Nat) → List (Nat × Nat)
  | [] => []
  | (k', v') :: rest => if k == k' then rest else (k', v') :: deleteModel k rest

def unionModel (l r : List (Nat × Nat)) : List (Nat × Nat) :=
  match l, r with
  | [], r => r
  | l, [] => l
  | (k1, v1) :: l', (k2, v2) :: r' =>
    if k1 < k2 then (k1, v1) :: unionModel l' ((k2, v2) :: r')
    else if k2 < k1 then (k2, v2) :: unionModel ((k1, v1) :: l') r'
    else (k1, v1) :: unionModel l' r'
termination_by l.length + r.length
decreasing_by all_goals (simp only [List.length_cons]; omega)

def property_InsertValid [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k ← generate (chooseNat keyLo keyHi (by decide))
  let v ← generate (chooseNat 0 valueBound (by decide))
  assume t.isBST
  check (t.insert k v).isBST s!"t={reprStr t}, k={k}, v={v}"

def property_InsertPost [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k ← generate (chooseNat keyLo keyHi (by decide))
  let k' ← generate (chooseNat keyLo keyHi (by decide))
  let v ← generate (chooseNat 0 valueBound (by decide))
  assume t.isBST
  let expected := if k' == k then some v else t.find? k'
  check ((t.insert k v).find? k' == expected) s!"t={reprStr t}, k={k}, k'={k'}, v={v}"

def property_InsertModel [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k ← generate (chooseNat keyLo keyHi (by decide))
  let v ← generate (chooseNat 0 valueBound (by decide))
  assume t.isBST
  check ((t.insert k v).toList == insertModel k v t.toList) s!"t={reprStr t}, k={k}, v={v}"

def property_DeleteValid [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k ← generate (chooseNat keyLo keyHi (by decide))
  assume t.isBST
  check (t.delete k).isBST s!"t={reprStr t}, k={k}"

def property_DeletePost [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k ← generate (chooseNat keyLo keyHi (by decide))
  let k' ← generate (chooseNat keyLo keyHi (by decide))
  assume t.isBST
  let expected := if k' == k then none else t.find? k'
  check ((t.delete k).find? k' == expected) s!"t={reprStr t}, k={k}, k'={k'}"

def property_DeleteModel [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k ← generate (chooseNat keyLo keyHi (by decide))
  assume t.isBST
  check ((t.delete k).toList == deleteModel k t.toList) s!"t={reprStr t}, k={k}"

def property_UnionValid [Gen G] (strategy : String) : PropM G Unit := do
  let t1 ← generate (Tree.gen strategy)
  let t2 ← generate (Tree.gen strategy)
  assume t1.isBST
  assume t2.isBST
  check (t1.union t2).isBST s!"t1={reprStr t1}, t2={reprStr t2}"

def property_UnionPost [Gen G] (strategy : String) : PropM G Unit := do
  let t1 ← generate (Tree.gen strategy)
  let t2 ← generate (Tree.gen strategy)
  let k ← generate (chooseNat keyLo keyHi (by decide))
  assume t1.isBST
  assume t2.isBST
  let expected := match t1.find? k with
    | some v => some v
    | none => t2.find? k
  check ((t1.union t2).find? k == expected) s!"t1={reprStr t1}, t2={reprStr t2}, k={k}"

def property_UnionModel [Gen G] (strategy : String) : PropM G Unit := do
  let t1 ← generate (Tree.gen strategy)
  let t2 ← generate (Tree.gen strategy)
  assume t1.isBST
  assume t2.isBST
  check ((t1.union t2).toList == unionModel t1.toList t2.toList) s!"t1={reprStr t1}, t2={reprStr t2}"

def property_InsertInsert [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k1 ← generate (chooseNat keyLo keyHi (by decide))
  let v1 ← generate (chooseNat 0 valueBound (by decide))
  let k2 ← generate (chooseNat keyLo keyHi (by decide))
  let v2 ← generate (chooseNat 0 valueBound (by decide))
  assume t.isBST
  let actual := ((t.insert k2 v2).insert k1 v1).toList
  let expected := insertModel k1 v1 (insertModel k2 v2 t.toList)
  check (actual == expected) s!"t={reprStr t}, k1={k1}, v1={v1}, k2={k2}, v2={v2}"

def property_InsertDelete [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k1 ← generate (chooseNat keyLo keyHi (by decide))
  let v1 ← generate (chooseNat 0 valueBound (by decide))
  let k2 ← generate (chooseNat keyLo keyHi (by decide))
  assume t.isBST
  let actual := ((t.delete k2).insert k1 v1).toList
  let expected := insertModel k1 v1 (deleteModel k2 t.toList)
  check (actual == expected) s!"t={reprStr t}, k1={k1}, v1={v1}, k2={k2}"

def property_DeleteInsert [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k1 ← generate (chooseNat keyLo keyHi (by decide))
  let k2 ← generate (chooseNat keyLo keyHi (by decide))
  let v2 ← generate (chooseNat 0 valueBound (by decide))
  assume t.isBST
  let actual := ((t.insert k2 v2).delete k1).toList
  let expected := deleteModel k1 (insertModel k2 v2 t.toList)
  check (actual == expected) s!"t={reprStr t}, k1={k1}, k2={k2}, v2={v2}"

def property_DeleteDelete [Gen G] (strategy : String) : PropM G Unit := do
  let t ← generate (Tree.gen strategy)
  let k1 ← generate (chooseNat keyLo keyHi (by decide))
  let k2 ← generate (chooseNat keyLo keyHi (by decide))
  assume t.isBST
  let actual := ((t.delete k2).delete k1).toList
  let expected := deleteModel k1 (deleteModel k2 t.toList)
  check (actual == expected) s!"t={reprStr t}, k1={k1}, k2={k2}"

def property_InsertUnion [Gen G] (strategy : String) : PropM G Unit := do
  let t1 ← generate (Tree.gen strategy)
  let t2 ← generate (Tree.gen strategy)
  let k ← generate (chooseNat keyLo keyHi (by decide))
  let v ← generate (chooseNat 0 valueBound (by decide))
  assume t1.isBST
  assume t2.isBST
  let actual := ((t1.union t2).insert k v).toList
  let expected := insertModel k v (unionModel t1.toList t2.toList)
  check (actual == expected) s!"t1={reprStr t1}, t2={reprStr t2}, k={k}, v={v}"

def property_DeleteUnion [Gen G] (strategy : String) : PropM G Unit := do
  let t1 ← generate (Tree.gen strategy)
  let t2 ← generate (Tree.gen strategy)
  let k ← generate (chooseNat keyLo keyHi (by decide))
  assume t1.isBST
  assume t2.isBST
  let actual := ((t1.union t2).delete k).toList
  let expected := deleteModel k (unionModel t1.toList t2.toList)
  check (actual == expected) s!"t1={reprStr t1}, t2={reprStr t2}, k={k}"

def property_UnionDeleteInsert [Gen G] (strategy : String) : PropM G Unit := do
  let t1 ← generate (Tree.gen strategy)
  let t2 ← generate (Tree.gen strategy)
  let k1 ← generate (chooseNat keyLo keyHi (by decide))
  let k2 ← generate (chooseNat keyLo keyHi (by decide))
  let v2 ← generate (chooseNat 0 valueBound (by decide))
  assume t1.isBST
  assume t2.isBST
  let actual := ((t1.delete k1).union (t2.insert k2 v2)).toList
  let expected := unionModel (deleteModel k1 t1.toList) (insertModel k2 v2 t2.toList)
  check (actual == expected) s!"t1={reprStr t1}, t2={reprStr t2}, k1={k1}, k2={k2}, v2={v2}"

def property_UnionUnionAssoc [Gen G] (strategy : String) : PropM G Unit := do
  let t1 ← generate (Tree.gen strategy)
  let t2 ← generate (Tree.gen strategy)
  let t3 ← generate (Tree.gen strategy)
  assume t1.isBST
  assume t2.isBST
  assume t3.isBST
  let lhs := ((t1.union t2).union t3).toList
  let rhs := (t1.union (t2.union t3)).toList
  check (lhs == rhs) s!"t1={reprStr t1}, t2={reprStr t2}, t3={reprStr t3}"

def property [Gen G] (name strategy : String) : PropM G Unit :=
  match name with
  | "InsertValid" => property_InsertValid strategy
  | "InsertPost" => property_InsertPost strategy
  | "InsertModel" => property_InsertModel strategy
  | "DeleteValid" => property_DeleteValid strategy
  | "DeletePost" => property_DeletePost strategy
  | "DeleteModel" => property_DeleteModel strategy
  | "UnionValid" => property_UnionValid strategy
  | "UnionPost" => property_UnionPost strategy
  | "UnionModel" => property_UnionModel strategy
  | "InsertInsert" => property_InsertInsert strategy
  | "InsertDelete" => property_InsertDelete strategy
  | "DeleteInsert" => property_DeleteInsert strategy
  | "DeleteDelete" => property_DeleteDelete strategy
  | "InsertUnion" => property_InsertUnion strategy
  | "DeleteUnion" => property_DeleteUnion strategy
  | "UnionDeleteInsert" => property_UnionDeleteInsert strategy
  | "UnionUnionAssoc" => property_UnionUnionAssoc strategy
  | _ => check false s!"unknown property '{name}'"

end Bst
