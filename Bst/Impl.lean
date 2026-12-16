/-!
# Binary search tree, `insert`

The only operation ported for this first slice of the workload. This file
holds the correct implementation and nothing else; bug variants are produced
out-of-line as patches applied on separate `etna/<bug-id>` branches, so no
branch of this repository ever shows more than one implementation of
`Tree.insert` at a time.
-/

namespace Bst

/-- A binary search tree mapping `Int` keys to `Nat` values. -/
inductive Tree where
  | leaf : Tree
  | node : Tree → Int → Nat → Tree → Tree
  deriving Repr, Inhabited, DecidableEq

/-- In-order traversal, as a `(key, value)` association list. -/
def Tree.toList : Tree → List (Int × Nat)
  | .leaf => []
  | .node l k v r => l.toList ++ (k, v) :: r.toList

/-- Look up a key. -/
def Tree.find? (k : Int) : Tree → Option Nat
  | .leaf => none
  | .node l k' v r =>
    if k < k' then l.find? k
    else if k' < k then r.find? k
    else some v

/-- The BST invariant: the in-order key sequence is strictly increasing. -/
def sortedKeys : List (Int × Nat) → Bool
  | [] => true
  | [_] => true
  | (k1, _) :: (k2, v2) :: rest => k1 < k2 && sortedKeys ((k2, v2) :: rest)

def Tree.isBST (t : Tree) : Bool := sortedKeys t.toList

/-- Insert `(k, v)`, overwriting any existing value stored at `k`. -/
def Tree.insert (k : Int) (v : Nat) : Tree → Tree
  | .leaf => .node .leaf k v .leaf
  | .node l k' v' r =>
    if k < k' then .node (l.insert k v) k' v' r
    else if k' < k then .node l k' v' (r.insert k v)
    else .node l k' v r

end Bst
