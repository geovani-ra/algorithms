import assert from "node:assert/strict";
import test from "node:test";
import { selectionSort } from "./selection-sort.ts";

test("selection sort - TypeScript", () => {
    assert.deepEqual(selectionSort([]), []);
    assert.deepEqual(selectionSort([7]), [7]);
    assert.deepEqual(selectionSort([5, 3, 8, 4, 2]), [2, 3, 4, 5, 8]);
    assert.deepEqual(selectionSort([3, -1, 3, 0, -1]), [-1, -1, 0, 3, 3]);
});
