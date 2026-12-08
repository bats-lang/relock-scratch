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

#pub fn is_green (c: color): bool

implement is_green (c) =
  case+ c of
  | Green() => true
  | _ => false

#pub fn print_color (c: color): void

implement print_color (c) = let
  val () = print_string("the color: ")
  val () = print_string(color_name(c))
  val () = print_string(", named")
  val () = print_newline()
in () end

#pub fn prerr_color (c: color): void

implement prerr_color (c) = let
  val () = prerr_string("the color: ")
  val () = prerr_string(color_name(c))
  val () = prerr_string(", named")
  val () = prerr_newline()
in () end

$UNITTEST.run begin

fn test_each_color_is_named (): bool =
  color_name(Red()) = "red" && color_name(Green()) = "green" && color_name(Blue()) = "blue"

end
