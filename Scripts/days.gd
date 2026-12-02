class_name Days extends DaysClass



func day_1(input: String = "") -> int:
	var value: Array[int] = main.get_ints(input)
	var result: Array[int]
	var counts: Dictionary[int, int]
	for num in value:
		if num in counts:
			counts[num] += 1
		else:
			counts[num] = 1
		
		for i in range(3):
			if result.is_empty():
				result.append(num)
				break
			
			var value_at_i: int = -1
			
			if len(result) >= i + 1:
				value_at_i = counts[result[i]]
			
			if counts[num] > value_at_i:
				if num in result:
					result.erase(num)
				
				if i >= len(result):
					result.append(num)
				else:
					result.insert(i, num)
				if result.size() > 3:
					result.remove_at(3)
				break
	
	#for num in counts:
		#for i in range(2):
			#var value_at_i: int = 1000
			#
			#if len(result) >= i + 1:
				#value_at_i = counts[result[i]]
			#
			#if counts[num] < value_at_i:
				#if num in result:
					#result.erase(num)
				#
				#if i >= len(result):
					#result.append(num)
				#else:
					#result.insert(i, num)
				#if result.size() > 3:
					#result.remove_at(3)
				#break
	
	log_message(result)
	var multiplied: int = 1
	for v in result:
		multiplied *= v
	return multiplied


func day_2(input: String = "obbvb") -> int:
	var order := "roygbv"
	log_message(day_2_part_1(input, order))
	return day_2_part_2(input, order)


func day_2_part_1(input: String, order: String = "roygbv") -> int:
	var current_pos := "r"
	var distance: int = 0
	for point: String in input.split():
		if not order.contains(point):
			continue
		distance += get_point_dist(current_pos, point)
		current_pos = point
	
	return distance


func get_point_dist(current: String, point: String, order := "roygbv") -> int:
	var result: int = order.find(point) - order.find(current)
	if result <= 0:
		result += 6
	return result


func day_2_part_2(input: String, order := "roygbv") -> int:
	var current := order[0]
	var modified_input := ""
	while not input.is_empty():
		var next_char: String
		for i in range(order.length()):
			next_char = order[order.find(current) - i]
			if next_char in input:
				break
			next_char = ""
		if next_char.is_empty():
			break
		modified_input += next_char
		current = next_char
		input = input.erase(input.find(next_char))
	
	return day_2_part_1(modified_input, order)
