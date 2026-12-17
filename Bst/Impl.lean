/-!
A Lean transcription of the BST case study from "How to Specify It!" (Hughes
et al.), as it appears in Etna's own reference workloads: the `marauders`
crate's bundled `test/rocq/BST.v` and `test/haskell/BST.hs`. `insert`,
`delete`, `join`, `belowKey`/`aboveKey` (named `below`/`above` in the
source; renamed here because `T.below`/`T.ibelow` collide with Lean's
auto-generated recursor helpers), and `union` are direct transcriptions of
those clauses, Nat keys included.
-/

namespace Bst

inductive Tree where
  | leaf : Tree
  | node : Tree → Nat → Nat → Tree → Tree
  deriving Repr, Inhabited, DecidableEq

def Tree.toList : Tree → List (Nat × Nat)
  | .leaf => []
  | .node l k v r => l.toList ++ (k, v) :: r.toList

def Tree.find? (k : Nat) : Tree → Option Nat
  | .leaf => none
  | .node l k' v r =>
    if k < k' then l.find? k
    else if k' < k then r.find? k
    else some v

def Tree.size : Tree → Nat
  | .leaf => 0
  | .node l _ _ r => l.size + r.size + 1

def sortedKeys : List (Nat × Nat) → Bool
  | [] => true
  | [_] => true
  | (k1, _) :: (k2, v2) :: rest => k1 < k2 && sortedKeys ((k2, v2) :: rest)

def Tree.isBST (t : Tree) : Bool := sortedKeys t.toList

def Tree.insert (k v : Nat) : Tree → Tree
  | .leaf => .node .leaf k v .leaf
  | .node l k' v' r =>
    if k < k' then .node (l.insert k v) k' v' r
    else if k' < k then .node l k' v' (r.insert k v)
    else .node l k' v r

def Tree.join : Tree → Tree → Tree
  | .leaf, r => r
  | l, .leaf => l
  | .node l k v r, .node l' k' v' r' => .node l k v (.node (Tree.join r l') k' v' r')

def Tree.delete (k : Nat) : Tree → Tree
  | .leaf => .leaf
  | .node l k' v' r =>
    if k < k' then .node (l.delete k) k' v' r
    else if k' < k then .node l k' v' (r.delete k)
    else Tree.join l r

def Tree.belowKey (k : Nat) : Tree → Tree
  | .leaf => .leaf
  | .node l k' v r => if k ≤ k' then Tree.belowKey k l else .node l k' v (Tree.belowKey k r)

def Tree.aboveKey (k : Nat) : Tree → Tree
  | .leaf => .leaf
  | .node l k' v r => if k' ≤ k then Tree.aboveKey k r else .node (Tree.aboveKey k l) k' v r

def Tree.unionAux : Nat → Tree → Tree → Tree
  | 0, _, _ => .leaf
  | _ + 1, .leaf, r => r
  | _ + 1, l, .leaf => l
  | f + 1, .node l k v r, t =>
    .node (Tree.unionAux f l (t.belowKey k)) k v (Tree.unionAux f r (t.aboveKey k))

def Tree.union (l r : Tree) : Tree := Tree.unionAux (l.size + r.size + 1) l r

end Bst
