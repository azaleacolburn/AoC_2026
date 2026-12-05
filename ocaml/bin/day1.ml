let solveWithOrder (sortby: (string* int)  -> (string * int) -> int) (lines: string list): int =
    let table = Hashtbl.create (List.length lines) in

    List.iter (fun id -> Hashtbl.replace table id
        (match Hashtbl.find_opt table id with
            | Some a -> a + 1
            | None -> 1)
    ) lines;

    match (List.map (fun (k, v) -> int_of_string k)
        (List.sort sortby (List.of_seq (Hashtbl.to_seq table)))) with
        | a :: b :: c :: tail -> a * b * c
        | _ -> assert false
;;

let part1 (lines: string list): int = solveWithOrder (fun a b -> snd b - snd a) lines;;
let part2 (lines: string list): int = solveWithOrder (fun a b -> snd a - snd b) lines;;
