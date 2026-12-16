# bst-lean — Injected Bugs

Lean + Basalt port of Etna's BST workload (insert slice).

Total mutations: 3

## Bug Index

| # | Variant | Name | Location | Injection | Fix Commit |
|---|---------|------|----------|-----------|------------|
| 1 | `insert_drop_right_subtree_55dbeca_1` | `insert_drop_right_subtree` | `patches/insert_drop_right_subtree_55dbeca_1.patch` | `patch` | — |
| 2 | `insert_keep_old_value_79c8010_1` | `insert_keep_old_value` | `patches/insert_keep_old_value_79c8010_1.patch` | `patch` | — |
| 3 | `insert_return_singleton_fafa12b_1` | `insert_return_singleton` | `patches/insert_return_singleton_fafa12b_1.patch` | `patch` | — |

## Property Mapping

| Variant | Property | Witness(es) |
|---------|----------|-------------|
| `insert_drop_right_subtree_55dbeca_1` | `InsertValid` | — |
| `insert_drop_right_subtree_55dbeca_1` | `InsertPost` | — |
| `insert_drop_right_subtree_55dbeca_1` | `InsertModel` | — |
| `insert_drop_right_subtree_55dbeca_1` | `InsertInsert` | — |
| `insert_keep_old_value_79c8010_1` | `InsertValid` | — |
| `insert_keep_old_value_79c8010_1` | `InsertPost` | — |
| `insert_keep_old_value_79c8010_1` | `InsertModel` | — |
| `insert_keep_old_value_79c8010_1` | `InsertInsert` | — |
| `insert_return_singleton_fafa12b_1` | `InsertValid` | — |
| `insert_return_singleton_fafa12b_1` | `InsertPost` | — |
| `insert_return_singleton_fafa12b_1` | `InsertModel` | — |
| `insert_return_singleton_fafa12b_1` | `InsertInsert` | — |

## Framework Coverage

| Property | proptest | quickcheck | crabcheck | hegel |
|----------|---------:|-----------:|----------:|------:|
| `InsertValid` | ✓ | ✓ | ✓ | ✓ |
| `InsertPost` | ✓ | ✓ | ✓ | ✓ |
| `InsertModel` | ✓ | ✓ | ✓ | ✓ |
| `InsertInsert` | ✓ | ✓ | ✓ | ✓ |

## Bug Details

### 1. unnamed

- **Property**: `InsertValid`, `InsertPost`, `InsertModel`, `InsertInsert`

### 2. insert_drop_right_subtree

- **Variant**: `insert_drop_right_subtree_55dbeca_1`
- **Location**: `patches/insert_drop_right_subtree_55dbeca_1.patch`
- **Property**: `InsertValid`, `InsertPost`, `InsertModel`, `InsertInsert`
- **Invariant violated**: insert k v t must insert into the right subtree when k is greater than the root key.
- **How the mutation triggers**: The k' < k branch returns the right subtree unchanged instead of recursing into it, so any key greater than the root is silently dropped.

### 3. insert_keep_old_value

- **Variant**: `insert_keep_old_value_79c8010_1`
- **Location**: `patches/insert_keep_old_value_79c8010_1.patch`
- **Property**: `InsertValid`, `InsertPost`, `InsertModel`, `InsertInsert`
- **Invariant violated**: insert k v t must overwrite the value stored at an existing key k.
- **How the mutation triggers**: The equal-key branch keeps the old value v' instead of the newly inserted v.

### 4. insert_return_singleton

- **Variant**: `insert_return_singleton_fafa12b_1`
- **Location**: `patches/insert_return_singleton_fafa12b_1.patch`
- **Property**: `InsertValid`, `InsertPost`, `InsertModel`, `InsertInsert`
- **Invariant violated**: insert k v t must extend t, not replace it.
- **How the mutation triggers**: insert ignores its tree argument entirely and always returns a single-node tree holding just (k, v).
