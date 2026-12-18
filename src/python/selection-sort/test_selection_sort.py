import unittest

from selection_sort import selection_sort


class SelectionSortTests(unittest.TestCase):
    def test_selection_sort(self) -> None:
        self.assertEqual(selection_sort([]), [])
        self.assertEqual(selection_sort([7]), [7])
        self.assertEqual(selection_sort([5, 3, 8, 4, 2]), [2, 3, 4, 5, 8])
        self.assertEqual(selection_sort([3, -1, 3, 0, -1]), [-1, -1, 0, 3, 3])

        print("Selection sort (Python): passed")


if __name__ == "__main__":
    unittest.main()
