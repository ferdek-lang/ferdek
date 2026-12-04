(* Wyrocznia dla ferdek0: drzewo programu z oryginalnego parsera (bez preprocesora) jako Ast.string_of_program.
   Tymczasowe - znika razem z OCaml-em. *)
let () =
  let ic = open_in_bin Sys.argv.(1) in
  let lexbuf = Lexing.from_channel ic in
  match Parser.program Lexer.token lexbuf with
  | p -> print_endline (Ast.string_of_program p)
  | exception _ -> print_endline "BLAD"
