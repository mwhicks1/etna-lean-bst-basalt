import Lake
open Lake DSL

package bst where

-- Local path dependency on Basalt. Points at the sibling checkout used during
-- development; a published version of this workload would instead pin a git
-- revision (`require basalt from git "https://github.com/.../basalt" @ "<rev>"`).
require basalt from "../basalt"

@[default_target]
lean_lib Bst where

lean_exe etna_bst where
  root := `EtnaBst.Main
