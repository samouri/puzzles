(* Advent of Code 2026, day 1.  Run: ./aoc 1 *)
open! Core

let day = 1

let example =
  {|
|}
;;

let input = lazy (Common.read_input day)

(* Debug: print_s [%message "here" (x : int list)] *)

let part1 input =
  let _lines = Common.lines input in
  0
;;

let part2 input =
  let _lines = Common.lines input in
  0
;;

let () =
  Common.run ~day ~part:1 ?expected:None ~example part1 input;
  Common.run ~day ~part:2 ?expected:None ~example part2 input
;;
