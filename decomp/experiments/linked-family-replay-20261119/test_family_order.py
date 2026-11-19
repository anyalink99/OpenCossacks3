import json
import unittest

from replay import HERE, roster
from recovery_prebind import family_priority, opportunities


class FamilyPriorityTests(unittest.TestCase):
    def test_last_binding_excludes_multi_gap_and_conflicting_bodies(self):
        def body(symbol,size,*pairs):
            return dict(symbol=symbol,size=size,blocked=False,bindings=[
                dict(compiled=a,native=v) for a,v in pairs])
        rows = [body("ready",7),body("one",20,(1,10)),body("two",80,(1,10),(2,20)),
                body("conflict-a",99,(3,30)),body("conflict-b",90,(3,40))]
        scores = family_priority([dict(rank=4,bodies=rows)],opportunities(rows,{},{},{}))
        self.assertEqual(scores[0]["ready_bytes"],7)
        self.assertEqual(scores[0]["best_remaining_bytes"],20)
        self.assertEqual(scores[0]["last_bindings"],[dict(compiled=1,native=10,symbols=["one"],bytes=20)])

    def test_command_ranking_matches_all_measured_families(self):
        results = json.loads((HERE/"diagnostics.json").read_bytes())
        plan = dict(ready=dict(symbols=[r["symbol"] for r in results["rows"] if r["pooled_ready"]]),
                    bindings=results["opportunities"])
        scores = family_priority([dict(rank=r,bodies=b) for r,b in roster().items()],plan)
        self.assertEqual({str(r["rank"]):[r["ready_bytes"],r["best_remaining_bytes"]] for r in scores},
                         results["scores"])


if __name__=="__main__":
    unittest.main()
