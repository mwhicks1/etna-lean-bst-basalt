import Lake
open Lake DSL

package bst where

require basalt from git "https://github.com/hgoldstein95/basalt" @ "ffca97ec79534b2f75b50058cfb8655a24416920"

@[default_target]
lean_lib Bst where

lean_exe etna_bst where
  root := `EtnaBst.Main
