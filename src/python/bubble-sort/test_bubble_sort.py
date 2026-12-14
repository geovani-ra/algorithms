import unittest

from bubble_sort import bubble_sort


class BubbleSortTests(unittest.TestCase):
    def test_bubble_sort(self) -> None:
        self.assertEqual(bubble_sort([5, 3, 8, 4, 2]), [2, 3, 4, 5, 8])
        self.assertEqual(bubble_sort([]), [])
        self.assertEqual(bubble_sort([7]), [7])
        self.assertEqual(bubble_sort([3, -1, 3, 0, -1]), [-1, -1, 0, 3, 3])

        values = [3, 1, 2]
        bubble_sort(values)
        self.assertEqual(values, [3, 1, 2])

        print("Bubble sort (Python): passed")


if __name__ == "__main__":
    unittest.main()
