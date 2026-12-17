import Basalt.Combinators
import Bst.Impl

namespace Bst

def valueBound : Nat := 99
def keyLo : Nat := 0
def keyHi : Nat := 20

/-- Adapted from Basalt's own example, `BasaltExamples/BST.lean`'s
`Tree.genBST` (recursively narrow the key range, draw a pivot, split): the
same generator `BasaltFuzz/BuggyBST.lean` already monomorphizes to `Int`
keys for its own fuzzing demo. Re-monomorphized here to `Nat` keys, for a
tree that stores values alongside keys. -/
def Tree.genDirect [Gen G] (lo hi : Nat) : G Tree := do
  if h : lo > hi then
    return .leaf
  else
    frequency! [
      (1, fun () => pure .leaf),
      (1, fun () => do
        let k ← chooseNat lo hi (by omega)
        let v ← chooseNat 0 valueBound (by omega)
        let l ← Tree.genDirect lo (k - 1)
        let r ← Tree.genDirect (k + 1) hi
        return .node l k v r)
    ] (by simp)
partial_fixpoint

def Tree.genByInsertion [Gen G] (lo hi : Nat) (h : lo ≤ hi := by gen_side_condition) : G Tree := do
  let kvs ← listOf (do
    let k ← chooseNat lo hi h
    let v ← chooseNat 0 valueBound (by omega)
    pure (k, v))
  pure (kvs.foldl (fun t (k, v) => t.insert k v) .leaf)

def Tree.gen [Gen G] (strategy : String) : G Tree :=
  if strategy == "byInsertion" then
    Tree.genByInsertion keyLo keyHi (by decide)
  else
    Tree.genDirect keyLo keyHi

end Bst
