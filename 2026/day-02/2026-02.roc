import "../../inputs/input-2026-02.txt" as input : List(U8)

idx : U8 -> U32
idx = |c|
    match c {
        'o' => 0
        'y' => 1
        'g' => 2
        'b' => 3
        'v' => 4
        'r' => 5
        _ => crash "bad input"
    }

char_dist = |a, b| (idx(b) + 5 - idx(a)) % 6 + 1
chain_dist = |chars| List.map2(chars.prepend('r'), chars, char_dist).sum()

main! = |_| {
    colours = input.drop_if(|c| c == '\n')

    part1 = colours |> chain_dist
    part2 = colours.sort_by_reversed(idx) |> chain_dist

    echo!("Part 1: ${part1.to_str()}\n")
    echo!("Part 2: ${part2.to_str()}\n")

	Ok({})
}

# ITS ROYGBV

