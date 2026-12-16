import Lake
open Lake DSL

package bst where

-- Local path dependency on Basalt, pointing at the fixed checkout on this
-- machine. Basalt has no published git remote yet; a relative path (e.g.
-- "../basalt") would break once this workload is cloned as a submodule into
-- an experiment directory, which nests it under `workloads/bst-lean/`. Once
-- Basalt is published, this should become
-- `require basalt from git "https://github.com/.../basalt" @ "<rev>"`.
require basalt from "/Users/mwh/src/basalt"

@[default_target]
lean_lib Bst where

lean_exe etna_bst where
  root := `EtnaBst.Main
