#include "share/atspre_staload.hats"
#use successor as S

(* the control of reject/successor-claimed-same: the successor of 1 is 2 *)
fn two (): int 2 = $S.successor(1)

implement main0 () = println! (two())
