let read_file path = In_channel.with_open_text path In_channel.input_all

type color = Red | Orange | Yellow | Green | Blue | Violet

let char_to_color = function
  | 'r' -> Red
  | 'o' -> Orange
  | 'y' -> Yellow
  | 'g' -> Green
  | 'b' -> Blue
  | 'v' -> Violet
  | _ -> raise Not_found

let color_to_pos = function
  | Red -> 0
  | Orange -> 1
  | Yellow -> 2
  | Green -> 3
  | Blue -> 4
  | Violet -> 5

let color_from_pos = function
  | 0 -> Red
  | 1 -> Orange
  | 2 -> Yellow
  | 3 -> Green
  | 4 -> Blue
  | 5 -> Violet
  | x ->
      print_endline ("color_from_pos " ^ string_of_int x);
      raise Not_found

(* https://stackoverflow.com/questions/54293362/how-can-i-use-the-normal-modulo-operation-in-ocaml *)
let ( mod ) x y = ((x mod y) + y) mod y

let dist start dest =
  let x = color_to_pos dest - color_to_pos start in
  if x = 0 then 6 else x mod 6

let solution path =
  let contents = read_file path in
  let program =
    contents |> String.trim |> String.to_seq |> Seq.map char_to_color
  in
  program
  |> Seq.fold_left
       (fun (total, pos) prg ->
         let dist = dist pos prg in
         let pos = (color_to_pos pos + dist) mod 6 in
         (total + dist, color_from_pos pos))
       (0, Red)
  |> fun (total, _) -> total

let () =
  let result = solution "../inputs/example1.txt" in
  print_endline ("Example 1 = " ^ string_of_int result);
  let result = solution "../inputs/example2.txt" in
  print_endline ("Example 2 = " ^ string_of_int result);
  let result = solution "../inputs/example3.txt" in
  print_endline ("Example 3 = " ^ string_of_int result);
  let result = solution "../inputs/example4.txt" in
  print_endline ("Example 4 = " ^ string_of_int result);
  let result = solution "../inputs/input.txt" in
  print_endline ("Solution = " ^ string_of_int result)
