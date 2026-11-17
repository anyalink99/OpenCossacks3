import copy,json,unittest
import verify as v

class SerializationTests(unittest.TestCase):
    def setUp(self):
        self.raw=(v.ORIGINAL/'proof.json').read_bytes();self.report=json.loads(self.raw)

    def test_exact_arrays_and_in_memory_tuples(self):
        v.exact_report(self.report,self.raw)
        self.report['ownership']['intervals']=[tuple(row) for row in self.report['ownership']['intervals']]
        v.exact_report(self.report,self.raw)

    def test_field_value_order_and_missing_evidence_rejected(self):
        mutations=[lambda r:r['ownership']['intervals'][0].__setitem__(0,0),
                   lambda r:r['functions'][0].__setitem__('native','00'),
                   lambda r:r['functions'].reverse(),
                   lambda r:r.pop('abi')]
        for mutate in mutations:
            with self.subTest(mutation=mutations.index(mutate)):
                report=copy.deepcopy(self.report);mutate(report)
                with self.assertRaises(AssertionError):v.exact_report(report,self.raw)

if __name__=='__main__':unittest.main()
