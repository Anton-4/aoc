#import "../example_input.txt" as example_input : Str
import "input.txt" as input : Str

main! = |_| {
	out =
		nr_lines_to_dec(input)
		|> multiply_most_common()

	echo!("${Str.inspect(out)}\n")
	Ok({})
}

multiply_most_common : List(Dec) -> I128
multiply_most_common = |nrs| {
	var $count_dict = Dict.empty()

	for nr in nrs {
		$count_dict = $count_dict.update(nr, |possible_value| match possible_value {
			Err(Missing) => Ok(1.0)
			Ok(count) => Ok(count + 1.0)
		})
	}

	$count_dict
		.to_list()
		.sort_by_reversed(|tup| {tup.1})
		.take_first(3)
		.map(|tup| tup.0)
		.fold(1, Dec.times)
		.round_to_i128()
}

nr_lines_to_dec : Str -> List(Dec)
nr_lines_to_dec = |lines| {
	lines
		.split_on("\n")
		.keep_oks(Dec.from_str)
}