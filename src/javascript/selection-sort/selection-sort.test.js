import assert from "node:assert/strict";
import test from "node:test";
import { selectionSort } from "./selection-sort.js";

test("selection sort - JavaScript", () => {
	assert.deepStrictEqual(selectionSort([]), []);
	assert.deepStrictEqual(selectionSort([7]), [7]);
	assert.deepStrictEqual(selectionSort([5, 3, 8, 4, 2]), [2, 3, 4, 5, 8]);
	assert.deepStrictEqual(selectionSort([3, -1, 3, 0, -1]), [-1, -1, 0, 3, 3]);
});