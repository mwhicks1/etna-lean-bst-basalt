# bst-lean — Injected Bugs

Lean + Basalt port of Etna's BST workload: insert, delete, union.

Total mutations: 8

## Bug Index

| # | Variant | Name | Location | Injection | Fix Commit |
|---|---------|------|----------|-----------|------------|
| 1 | `delete_drop_surrounding_node_0b76328_1` | `delete_drop_surrounding_node` | `patches/delete_drop_surrounding_node_0b76328_1.patch` | `patch` | — |
| 2 | `delete_swap_branches_d24ddf3_1` | `delete_swap_branches` | `patches/delete_swap_branches_d24ddf3_1.patch` | `patch` | — |
| 3 | `insert_drop_right_subtree_e4d8048_1` | `insert_drop_right_subtree` | `patches/insert_drop_right_subtree_e4d8048_1.patch` | `patch` | — |
| 4 | `insert_keep_old_value_0b42004_1` | `insert_keep_old_value` | `patches/insert_keep_old_value_0b42004_1.patch` | `patch` | — |
| 5 | `insert_return_singleton_c9134f0_1` | `insert_return_singleton` | `patches/insert_return_singleton_c9134f0_1.patch` | `patch` | — |
| 6 | `union_ignore_right_structure_0f49e1f_1` | `union_ignore_right_structure` | `patches/union_ignore_right_structure_0f49e1f_1.patch` | `patch` | — |
| 7 | `union_mishandle_unequal_keys_8ea565f_1` | `union_mishandle_unequal_keys` | `patches/union_mishandle_unequal_keys_8ea565f_1.patch` | `patch` | — |
| 8 | `union_swap_sides_fallthrough_046e2e1_1` | `union_swap_sides_fallthrough` | `patches/union_swap_sides_fallthrough_046e2e1_1.patch` | `patch` | — |

## Property Mapping

| Variant | Property | Witness(es) |
|---------|----------|-------------|
| `delete_drop_surrounding_node_0b76328_1` | `DeletePost` | — |
| `delete_drop_surrounding_node_0b76328_1` | `DeleteModel` | — |
| `delete_drop_surrounding_node_0b76328_1` | `InsertDelete` | — |
| `delete_drop_surrounding_node_0b76328_1` | `DeleteInsert` | — |
| `delete_drop_surrounding_node_0b76328_1` | `DeleteDelete` | — |
| `delete_drop_surrounding_node_0b76328_1` | `DeleteUnion` | — |
| `delete_drop_surrounding_node_0b76328_1` | `UnionDeleteInsert` | — |
| `delete_swap_branches_d24ddf3_1` | `DeletePost` | — |
| `delete_swap_branches_d24ddf3_1` | `DeleteModel` | — |
| `delete_swap_branches_d24ddf3_1` | `InsertDelete` | — |
| `delete_swap_branches_d24ddf3_1` | `DeleteInsert` | — |
| `delete_swap_branches_d24ddf3_1` | `DeleteDelete` | — |
| `delete_swap_branches_d24ddf3_1` | `DeleteUnion` | — |
| `delete_swap_branches_d24ddf3_1` | `UnionDeleteInsert` | — |
| `insert_drop_right_subtree_e4d8048_1` | `InsertPost` | — |
| `insert_drop_right_subtree_e4d8048_1` | `InsertModel` | — |
| `insert_drop_right_subtree_e4d8048_1` | `InsertInsert` | — |
| `insert_drop_right_subtree_e4d8048_1` | `InsertDelete` | — |
| `insert_drop_right_subtree_e4d8048_1` | `DeleteInsert` | — |
| `insert_drop_right_subtree_e4d8048_1` | `InsertUnion` | — |
| `insert_drop_right_subtree_e4d8048_1` | `UnionDeleteInsert` | — |
| `insert_keep_old_value_0b42004_1` | `InsertPost` | — |
| `insert_keep_old_value_0b42004_1` | `InsertModel` | — |
| `insert_keep_old_value_0b42004_1` | `InsertInsert` | — |
| `insert_keep_old_value_0b42004_1` | `InsertDelete` | — |
| `insert_keep_old_value_0b42004_1` | `DeleteInsert` | — |
| `insert_keep_old_value_0b42004_1` | `InsertUnion` | — |
| `insert_keep_old_value_0b42004_1` | `UnionDeleteInsert` | — |
| `insert_return_singleton_c9134f0_1` | `InsertPost` | — |
| `insert_return_singleton_c9134f0_1` | `InsertModel` | — |
| `insert_return_singleton_c9134f0_1` | `InsertInsert` | — |
| `insert_return_singleton_c9134f0_1` | `InsertDelete` | — |
| `insert_return_singleton_c9134f0_1` | `DeleteInsert` | — |
| `insert_return_singleton_c9134f0_1` | `InsertUnion` | — |
| `insert_return_singleton_c9134f0_1` | `UnionDeleteInsert` | — |
| `union_ignore_right_structure_0f49e1f_1` | `UnionValid` | — |
| `union_ignore_right_structure_0f49e1f_1` | `UnionPost` | — |
| `union_ignore_right_structure_0f49e1f_1` | `UnionModel` | — |
| `union_ignore_right_structure_0f49e1f_1` | `InsertUnion` | — |
| `union_ignore_right_structure_0f49e1f_1` | `DeleteUnion` | — |
| `union_ignore_right_structure_0f49e1f_1` | `UnionDeleteInsert` | — |
| `union_mishandle_unequal_keys_8ea565f_1` | `UnionValid` | — |
| `union_mishandle_unequal_keys_8ea565f_1` | `UnionPost` | — |
| `union_mishandle_unequal_keys_8ea565f_1` | `UnionModel` | — |
| `union_mishandle_unequal_keys_8ea565f_1` | `InsertUnion` | — |
| `union_mishandle_unequal_keys_8ea565f_1` | `DeleteUnion` | — |
| `union_mishandle_unequal_keys_8ea565f_1` | `UnionDeleteInsert` | — |
| `union_mishandle_unequal_keys_8ea565f_1` | `UnionUnionAssoc` | — |
| `union_swap_sides_fallthrough_046e2e1_1` | `UnionPost` | — |
| `union_swap_sides_fallthrough_046e2e1_1` | `UnionModel` | — |
| `union_swap_sides_fallthrough_046e2e1_1` | `InsertUnion` | — |
| `union_swap_sides_fallthrough_046e2e1_1` | `DeleteUnion` | — |
| `union_swap_sides_fallthrough_046e2e1_1` | `UnionDeleteInsert` | — |
| `union_swap_sides_fallthrough_046e2e1_1` | `UnionUnionAssoc` | — |

## Framework Coverage

| Property | proptest | quickcheck | crabcheck | hegel |
|----------|---------:|-----------:|----------:|------:|
| `InsertValid` | ✓ | ✓ | ✓ | ✓ |
| `InsertPost` | ✓ | ✓ | ✓ | ✓ |
| `InsertModel` | ✓ | ✓ | ✓ | ✓ |
| `DeleteValid` | ✓ | ✓ | ✓ | ✓ |
| `DeletePost` | ✓ | ✓ | ✓ | ✓ |
| `DeleteModel` | ✓ | ✓ | ✓ | ✓ |
| `UnionValid` | ✓ | ✓ | ✓ | ✓ |
| `UnionPost` | ✓ | ✓ | ✓ | ✓ |
| `UnionModel` | ✓ | ✓ | ✓ | ✓ |
| `InsertInsert` | ✓ | ✓ | ✓ | ✓ |
| `InsertDelete` | ✓ | ✓ | ✓ | ✓ |
| `DeleteInsert` | ✓ | ✓ | ✓ | ✓ |
| `DeleteDelete` | ✓ | ✓ | ✓ | ✓ |
| `InsertUnion` | ✓ | ✓ | ✓ | ✓ |
| `DeleteUnion` | ✓ | ✓ | ✓ | ✓ |
| `UnionDeleteInsert` | ✓ | ✓ | ✓ | ✓ |
| `UnionUnionAssoc` | ✓ | ✓ | ✓ | ✓ |

## Bug Details

### 1. unnamed

- **Property**: `InsertValid`, `InsertPost`, `InsertModel`, `DeleteValid`, `DeletePost`, `DeleteModel`, `UnionValid`, `UnionPost`, `UnionModel`, `InsertInsert`, `InsertDelete`, `DeleteInsert`, `DeleteDelete`, `InsertUnion`, `DeleteUnion`, `UnionDeleteInsert`, `UnionUnionAssoc`

### 2. delete_drop_surrounding_node

- **Variant**: `delete_drop_surrounding_node_0b76328_1`
- **Location**: `patches/delete_drop_surrounding_node_0b76328_1.patch`
- **Property**: `DeletePost`, `DeleteModel`, `InsertDelete`, `DeleteInsert`, `DeleteDelete`, `DeleteUnion`, `UnionDeleteInsert`
- **Invariant violated**: delete k t must remove only k, keeping every other entry.
- **How the mutation triggers**: Both recursive branches discard the current node and the opposite subtree entirely, returning just the recursive result, so deleting any key annihilates everything on one side of the tree.

### 3. delete_swap_branches

- **Variant**: `delete_swap_branches_d24ddf3_1`
- **Location**: `patches/delete_swap_branches_d24ddf3_1.patch`
- **Property**: `DeletePost`, `DeleteModel`, `InsertDelete`, `DeleteInsert`, `DeleteDelete`, `DeleteUnion`, `UnionDeleteInsert`
- **Invariant violated**: delete must recurse left when k is less than the current key and right when it is greater.
- **How the mutation triggers**: The two comparison branches are swapped, so delete searches the wrong subtree whenever the key being deleted isn't already at the root; on inputs where that distinction doesn't matter it still looks correct.

### 4. insert_drop_right_subtree

- **Variant**: `insert_drop_right_subtree_e4d8048_1`
- **Location**: `patches/insert_drop_right_subtree_e4d8048_1.patch`
- **Property**: `InsertPost`, `InsertModel`, `InsertInsert`, `InsertDelete`, `DeleteInsert`, `InsertUnion`, `UnionDeleteInsert`
- **Invariant violated**: insert k v t must insert into the right subtree when k is greater than the root key.
- **How the mutation triggers**: The k' < k branch returns the right subtree unchanged instead of recursing into it, so any key greater than the root is silently dropped.

### 5. insert_keep_old_value

- **Variant**: `insert_keep_old_value_0b42004_1`
- **Location**: `patches/insert_keep_old_value_0b42004_1.patch`
- **Property**: `InsertPost`, `InsertModel`, `InsertInsert`, `InsertDelete`, `DeleteInsert`, `InsertUnion`, `UnionDeleteInsert`
- **Invariant violated**: insert k v t must overwrite the value stored at an existing key k.
- **How the mutation triggers**: The equal-key branch keeps the old value v' instead of the newly inserted v.

### 6. insert_return_singleton

- **Variant**: `insert_return_singleton_c9134f0_1`
- **Location**: `patches/insert_return_singleton_c9134f0_1.patch`
- **Property**: `InsertPost`, `InsertModel`, `InsertInsert`, `InsertDelete`, `DeleteInsert`, `InsertUnion`, `UnionDeleteInsert`
- **Invariant violated**: insert k v t must extend t, not replace it.
- **How the mutation triggers**: insert ignores its tree argument entirely and always returns a single-node tree holding just (k, v).

### 7. union_ignore_right_structure

- **Variant**: `union_ignore_right_structure_0f49e1f_1`
- **Location**: `patches/union_ignore_right_structure_0f49e1f_1.patch`
- **Property**: `UnionValid`, `UnionPost`, `UnionModel`, `InsertUnion`, `DeleteUnion`, `UnionDeleteInsert`
- **Invariant violated**: union l r must place every key of r at its correct position relative to l, not just graft r in as-is.
- **How the mutation triggers**: Instead of splitting r around the current key before recursing, the right tree is grafted in whole, so keys of r that belong on the other side of the split point end up ordered against the wrong parent, breaking the BST invariant whenever they straddle it.

### 8. union_mishandle_unequal_keys

- **Variant**: `union_mishandle_unequal_keys_8ea565f_1`
- **Location**: `patches/union_mishandle_unequal_keys_8ea565f_1.patch`
- **Property**: `UnionValid`, `UnionPost`, `UnionModel`, `InsertUnion`, `DeleteUnion`, `UnionDeleteInsert`, `UnionUnionAssoc`
- **Invariant violated**: union must resolve every key comparison consistently, keeping the left tree's value at any duplicate key.
- **How the mutation triggers**: The fallthrough case for k > k' swaps the two trees and recurses instead of handling the comparison directly, so on about half of all unequal-key comparisons the recursion effectively processes the operands in the wrong order, and duplicate keys can resolve to the wrong tree's value.

### 9. union_swap_sides_fallthrough

- **Variant**: `union_swap_sides_fallthrough_046e2e1_1`
- **Location**: `patches/union_swap_sides_fallthrough_046e2e1_1.patch`
- **Property**: `UnionPost`, `UnionModel`, `InsertUnion`, `DeleteUnion`, `UnionDeleteInsert`, `UnionUnionAssoc`
- **Invariant violated**: same as union_mishandle_unequal_keys: union must resolve every key comparison consistently.
- **How the mutation triggers**: A subtler variant: the k < k' branch is rewritten with an explicit split of the second tree, but the final fallthrough for k > k' still swaps the two trees' roles, so that comparison still inverts which tree's value should win.
