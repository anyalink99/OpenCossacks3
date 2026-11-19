import unittest

from recovery_yield import LastDependency, estimates, ordered


class LastDependencyTests(unittest.TestCase):
    def test_release_only_once_on_the_last_exact_pair(self):
        table = (100, 200)
        call = (300, 400)
        queue = LastDependency({"first": [table], "second": [call, table, call]})
        self.assertEqual(queue.arrive((100, 204)), ([], []))
        self.assertEqual(queue.arrive(table), (["first", "second"], ["first"]))
        self.assertEqual(queue.arrive(table), ([], []))
        self.assertEqual(queue.arrive(call), (["second"], ["second"]))
        self.assertEqual(queue.arrive(call), ([], []))

    def test_shared_work_has_two_consumers_and_blocked_bytes_get_no_yield(self):
        pair = {"compiled": 10, "native": 20, "names": ["sample"], "storage_sites": []}
        bodies = [
            {"size": 8, "bindings": [pair, pair], "blocked": False},
            {"size": 10, "bindings": [pair], "blocked": False},
            {"size": 40, "bindings": [], "blocked": True},
        ]
        before = estimates(bodies, set(), 1)
        after = estimates(bodies, {(10, 20)}, 1)
        self.assertEqual((before["size"], before["last"], before["work_units"]), (58, 18, 5))
        self.assertEqual((after["ready"], after["last"], after["expected_bytes"]), (18, 0, 18))
        self.assertEqual(estimates(bodies[::-1], set(), 1), before)
        families = [{"rank": 1, "score": before}, {"rank": 2, "score": after}]
        self.assertEqual([f["rank"] for f in ordered(families, "rate")], [2, 1])
        self.assertEqual([f["rank"] for f in ordered(families, "size")], [1, 2])
        with self.assertRaises(ValueError):
            estimates(bodies, set(), 0)


if __name__ == "__main__":
    unittest.main()
