(* Shared helpers for AoC 2026, used as [Common.lines] etc. from days/. *)

open! Core

(* Relative to the 2026 root, which is where ./aoc runs days from. *)
let read_input day = In_channel.read_all (sprintf "inputs/day%02d.txt" day)

(* Non-empty, stripped lines.  Works on both {|...|} examples and inputs. *)
let lines s =
  String.split_lines s
  |> List.map ~f:String.strip
  |> List.filter ~f:(Fn.non String.is_empty)
;;

(* Blank-line-separated blocks, each as its lines. *)
let blocks s =
  String.split_lines s
  |> List.map ~f:String.strip
  |> List.group ~break:(fun a b -> String.is_empty a || String.is_empty b)
  |> List.filter ~f:(List.exists ~f:(Fn.non String.is_empty))
;;

(* Every (possibly negative) integer appearing in [s], in order. *)
let ints s =
  let n = String.length s in
  let rec go i acc =
    if i >= n
    then List.rev acc
    else (
      let neg = Char.equal s.[i] '-' && i + 1 < n && Char.is_digit s.[i + 1] in
      let start = if neg then i + 1 else i in
      let j = ref start in
      while !j < n && Char.is_digit s.[!j] do
        incr j
      done;
      if !j = start
      then go (i + 1) acc
      else (
        let v = Int.of_string (String.sub s ~pos:start ~len:(!j - start)) in
        go !j ((if neg then -v else v) :: acc)))
  in
  go 0 []
;;

(* Grid as rows of chars: g.(row).(col). *)
let grid s = lines s |> List.map ~f:String.to_array |> Array.of_list

(* Check [f] on the example (skipped while [expected] is None), then print
   the answer on the real input with wall-clock timing. *)
let run ~day ~part ?expected ~example f input =
  Option.iter expected ~f:(fun expected ->
    let actual = f example in
    if expected <> actual
    then raise_s [%message "example failed" (day : int) (part : int) (expected : int) (actual : int)]);
  let t0 = Time_ns.now () in
  let answer = f (Lazy.force input) in
  let elapsed = Time_ns.diff (Time_ns.now ()) t0 in
  printf "Day %d part %d: %d  (%s)\n%!" day part answer (Time_ns.Span.to_string_hum elapsed)
;;
