export function selectionSort(values) {
	let result = [...values];

	for (let sortPartIndex = 0; sortPartIndex < result.length - 1; sortPartIndex++) {

		let minIndex = sortPartIndex;

		for (let unsortPartIndex = sortPartIndex + 1; unsortPartIndex < result.length; unsortPartIndex++) {

			if (result[unsortPartIndex] < result[minIndex]) {
				minIndex = unsortPartIndex;
			}
		}

		if (minIndex !== sortPartIndex) {
			let temp = result[sortPartIndex];

			result[sortPartIndex] = result[minIndex];
			result[minIndex] = temp;
		}
	}

	return result;
}