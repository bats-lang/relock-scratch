#include "share/atspre_staload.hats"
#use successor as S

(* the successor of 1 claimed to be 1: the compiler must refuse it *)
fn same (): int 1 = $S.successor(1)

implement main0 () = println! (same())
