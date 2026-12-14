import assert from "node:assert/strict";
import test from "node:test";
import { factorial } from "./factorial.ts";

test("factorial - Typescript", () => {
    assert.equal(factorial(0), 1);
    assert.equal(factorial(1), 1);
    assert.equal(factorial(2), 2);
    assert.equal(factorial(3), 6);
    assert.equal(factorial(4), 24);
    assert.equal(factorial(5), 120);
});