import "../../inputs/input-2026-01.txt" as input : Str

main! = |_| {
    inc_count = |dict, key| dict.update(key, |val| Ok((val ?? 0) + 1))
    product = |list| list.fold(1, U32.times)

    ordered = input
        .split_on("\n")
        .keep_oks(U32.from_str)
        .fold(Dict.empty(), inc_count)
        .to_list()
        .sort_by(|(_, count)| count)
        .map(|(num, _)| num)

    part1 = ordered.take_last(3) |> product
    part2 = ordered.take_first(3) |> product

    echo!(part1.to_str())
    echo!("\n")
    echo!(part2.to_str())

	Ok({})
}
