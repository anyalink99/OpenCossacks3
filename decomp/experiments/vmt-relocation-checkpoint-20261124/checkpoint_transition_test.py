"""Test the accepted 2,879-byte transition and the additional 41,576-byte transition."""
from pathlib import Path
import importlib.util
import sys
import unittest
from unittest.mock import patch
from vmt_transition import HERE, PACKAGE, ROOT, check_pins, split_chunks, verify_transition

HISTORICAL = HERE.parent / "combined-publication-20261122"
sys.path.insert(0, str(HISTORICAL))
spec = importlib.util.spec_from_file_location("_accepted_transition_test", HISTORICAL / "test_transition.py")
historical = importlib.util.module_from_spec(spec)
spec.loader.exec_module(historical)


class DataTransitions(unittest.TestCase):
    def test_transitions(self):
        check_pins()
        current = historical.load(ROOT / "decomp/recovered")
        original = split_chunks(current["chunks"])
        verify_transition(original, current["chunks"])
        with self.assertRaises(ValueError):
            verify_transition(original, current["chunks"][:-1])
        # Retain the original suite and its two baseline hashes and poison assertion verbatim.
        with patch.object(historical, "load", return_value=dict(current, chunks=original)):
            historical.CombinedDataTransition().test_combined_template_poison()
        sys.path.insert(0, str(PACKAGE))
        proof_spec = importlib.util.spec_from_file_location("_vmt_verifier", PACKAGE / "verify.py")
        verifier = importlib.util.module_from_spec(proof_spec)
        proof_spec.loader.exec_module(verifier)
        verifier.main(False, False)
        native = (ROOT / "decomp/game/cossacks.exe").read_bytes()
        before, _ = historical.dependencies(dict(current, chunks=original), native, 2, False)
        after, _ = historical.dependencies(current, native, 2, False)
        import physical
        owners = list(physical.owners(lambda name: (ROOT / name).read_bytes(), current, native))
        expected = {i for row in owners for i in range(row["file_offset"], row["file_offset"] + row["size"])}
        self.assertFalse(any(not a and b for a,b in zip(before, after)))
        self.assertEqual({i for i,(a,b) in enumerate(zip(before, after)) if a != b}, expected)
        self.assertEqual(len(expected), 41576)


if __name__ == "__main__":
    unittest.main()
