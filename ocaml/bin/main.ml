open Day1;;

let read_lines filename = In_channel.with_open_text filename In_channel.input_lines ;;

let lines = read_lines "./inputs/day1.txt";;

print_int (Day1.part1 lines);;
print_newline();;
print_int (Day1.part2 lines);;
