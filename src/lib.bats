(* scratch-940 -- the library that the pull requests of repository-prototype#940's checks
   change: a match of three colors whose test needs each arm. Keyword: text-lint review. *)

#include "share/atspre_staload.hats"

#pub datatype color = Red | Green | Blue

#pub fn color_name (c: color): string

implement color_name (c) =
  case+ c of
  | Red() => "red"
  | Green() => "green"
  | Blue() => "blue"

#pub fn is_warm (c: color): bool

implement is_warm (c) =
  case+ c of
  | Red() => true
  | Green() => false
  | Blue() => false

$UNITTEST.run begin

fn test_each_color_is_named (): bool =
  color_name(Red()) = "red" && color_name(Green()) = "green" && color_name(Blue()) = "blue"

fn test_only_red_is_warm (): bool =
  is_warm(Red()) && ~is_warm(Green()) && ~is_warm(Blue())

end
