(* scratch-949 -- a package for the scratch run of bats-lang/repository-prototype#1101: a match that
   names every constructor, and a test that needs each arm, so the mutants step of package-check.yml
   has arms to change and no check finds a fault in them. *)

#include "share/atspre_staload.hats"

#pub datatype shade = Light | Dark

#pub fn shade_of (s: shade): int

implement shade_of (s) =
  case+ s of
  | Light() => 1
  | Dark() => 2

$UNITTEST.run begin

fn test_light_is_one (): bool = shade_of(Light()) = 1

fn test_dark_is_two (): bool = shade_of(Dark()) = 2

end
