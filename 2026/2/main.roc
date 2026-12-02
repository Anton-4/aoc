import "input1.txt" as input1 : Str

waypoint_pattern : List(U8)
waypoint_pattern = "oygbvr".to_utf8()
pattern_len = waypoint_pattern.len()

main! = |_| {
	#echo!("${Str.inspect(calc_distance(input1))}\n")
	echo!("${Str.inspect(calc_distance(rearrange(input1)))}\n")
	Ok({})
}

calc_distance : Str -> U64
calc_distance = |program| {
	
	var $waypoint_cursor = 0

	program_lst = program.to_utf8()
	program_len = List.len(program_lst)

	var $distance = 1
	var $program_cursor = 0
	var $current_program_waypoint = program_lst.get($program_cursor) ?? crash("program_cursor exceeded program_lst length")

	while $program_cursor < program_len {
		curr_pattern_waypoint = waypoint_pattern.get($waypoint_cursor) ?? crash("waypoint_cursor exceeded waypoint_pattern lenght")

		if curr_pattern_waypoint == $current_program_waypoint {
			$program_cursor = $program_cursor + 1

			if $program_cursor >= program_len {
				return $distance
			} else {
				$current_program_waypoint = program_lst.get($program_cursor) ?? crash("program_cursor exceeded program_lst length")
			}
		}

		$waypoint_cursor = ($waypoint_cursor + 1) % pattern_len
		$distance = $distance + 1
	}

	$distance
}

rearrange : Str -> Str
rearrange = |orig_program| {
	orig_program_lst = orig_program.to_utf8()

	sorted = orig_program_lst.sort_with(|waypoint_a, waypoint_b| {
		index_a = waypoint_pattern.find_first_index(|wp| wp == waypoint_a) ?? 0
		index_b = waypoint_pattern.find_first_index(|wp| wp == waypoint_b) ?? 0

		if index_a < index_b {
			After
		} else if index_a == index_b {
			Same
		} else {
			Before
		}
	})

	Str.from_utf8_lossy(sorted)
}

expect calc_distance("roygbv") == 11
expect calc_distance("vbgyor") == 30
expect calc_distance("vvvvvv") == 35

expect rearrange("rybryb") == "rrbbyy"
expect rearrange("vrvbvg") == "rvvvbg"

expect calc_distance(rearrange("groovyyoyo")) == 55
expect calc_distance(rearrange("roygbvroygbvroygbv")) == 103