def selection_sort(values: list[int]) -> list[int]:
    result = values.copy()

    for sort_part_index in range(len(result) - 1):
        min_index = sort_part_index

        for unsort_part_index in range(sort_part_index + 1, len(result)):
            if result[unsort_part_index] < result[min_index]:
                min_index = unsort_part_index

        if min_index != sort_part_index:
            result[sort_part_index], result[min_index] = result[min_index], result[sort_part_index]

    return result
