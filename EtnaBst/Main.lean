import Basalt.IO
import Basalt.PBT.Campaign
import Bst.Spec

/-!
# `etna_bst` — the Etna `solve` entry point

`lake exe etna_bst <strategy> <property>` runs one Basalt IO campaign and
prints a single line of JSON on stdout matching Etna's
`campaign-result.schema.json`, as required by `etna-cli`'s driver (which scans
a subprocess's stdout/stderr for a bare JSON object).
-/

open Basalt.PBT

/-- Internal test budget for a campaign that finds no bug. Etna's own
`trials`/`timeout` fields govern how many *subprocesses* get run and how long
each may run; this budget is this workload's own choice of how much internal
work one subprocess does before giving up. -/
def defaultRuns : Nat := 10000

def defaultMaxDiscardRatio : Nat := 20

/-- Soft internal deadline, shorter than etna-cli's own `timeout`, so a clean
`passed`/`gave_up` JSON line is emitted before the external timeout kills the
process. -/
def defaultMaxSeconds : Nat := 55

def jsonEscape (s : String) : String :=
  String.ofList (s.toList.flatMap fun c =>
    match c with
    | '"' => ['\\', '"']
    | '\\' => ['\\', '\\']
    | '\n' => ['\\', 'n']
    | '\r' => ['\\', 'r']
    | '\t' => ['\\', 't']
    | c => [c])

def jsonString (s : String) : String := "\"" ++ jsonEscape s ++ "\""

/-- Print one compact JSON line matching `campaign-result.schema.json`. -/
def emit (status : String) (tests discards timeMs : Nat) (counterexample? : Option String) :
    IO Unit := do
  let base : List (String × String) :=
    [("status", jsonString status),
     ("tests", toString tests),
     ("discarded", toString discards),
     ("time", jsonString s!"{timeMs}ms")]
  let withCe := base ++ ((counterexample?.map fun c => [("counterexample", jsonString c)]).getD [])
  let body := String.intercalate ", " (withCe.map fun (k, v) => jsonString k ++ ": " ++ v)
  IO.println ("{" ++ body ++ "}")

def main (args : List String) : IO UInt32 := do
  match args with
  | [strategy, propertyName] =>
    let startMs ← IO.monoMsNow
    let step : IO TestOutcome := runProp (G := IO) (Bst.property propertyName strategy)
    let r ← runCampaign step defaultRuns defaultMaxDiscardRatio (some defaultMaxSeconds)
    let elapsedMs := (← IO.monoMsNow) - startMs
    if r.counterexample?.isSome then
      emit "found_bug" r.runs r.discards elapsedMs r.counterexample?
    else if r.gaveUp then
      emit "gave_up" r.runs r.discards elapsedMs none
    else
      emit "passed" r.runs r.discards elapsedMs none
    return 0
  | _ =>
    IO.eprintln "usage: etna_bst <strategy> <property>"
    return 1
