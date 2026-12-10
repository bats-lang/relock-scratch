(* successor -- the fixture library of bats-lang/repository-prototype#523: one function whose
   type its tests/static fixtures check, run by `bats fixtures tests/static` *)

#include "share/atspre_staload.hats"

#pub fun successor {n:int} (n: int n): int (n + 1)

implement successor (n) = n + 1
