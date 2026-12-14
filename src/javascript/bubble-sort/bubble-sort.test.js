import assert from "node:assert/strict";
import test from "node:test";
import { bubbleSort } from "./bubble-sort.js";

test("bubble sort - JavaScript", () => {
    assert.deepEqual(bubbleSort([5, 3, 8, 4, 2]), [2, 3, 4, 5, 8]);
    assert.deepEqual(bubbleSort([]), []);
    assert.deepEqual(bubbleSort([7]), [7]);
    assert.deepEqual(bubbleSort([3, -1, 3, 0, -1]), [-1, -1, 0, 3, 3]);

    const values = [3, 1, 2];
    bubbleSort(values);
    assert.deepEqual(values, [3, 1, 2]);

    console.log("Bubble sort (JavaScript): passed");
});
