import sys
from pathlib import Path
import unittest

sys.path.insert(0,str(Path(__file__).resolve().parents[3]/'tools'))
from recovery_prebind import bodies_of, opportunities


def body(name,va,size,*pairs):
    return dict(symbol=name,va=va,size=size,blocked=False,
                bindings=[dict(compiled=ca,native=na) for ca,na in pairs])


class PlanTests(unittest.TestCase):
    def test_shared_binding_and_multiple_blockers(self):
        a,b=(10,100),(20,200)
        one=body('One',1,10,a)
        two=body('Two',2,20,a,b)
        selected=bodies_of([dict(bodies=[one,two]),dict(bodies=[one])])
        result=opportunities(selected,{}, {10:(100,'a'),20:(200,'b')},{})
        self.assertEqual(result['ready'],dict(bodies=2,bytes=30,symbols=['One','Two']))
        first,second=result['bindings']
        self.assertEqual((first['alone']['bytes'],second['alone']['bytes']),(10,0))
        self.assertEqual((first['with_other_witnesses']['bytes'],second['with_other_witnesses']['bytes']),(30,20))

    def test_uncertain_conflicting_and_wrong_pairs(self):
        rows=[body('A',1,10,(10,100)),body('B',2,11,(10,104)),body('C',3,12,(20,200))]
        rows.append(dict(body('D',4,13,(30,300)),blocked=True))
        result=opportunities(rows,{}, {10:(100,'a'),20:(204,'wrong'),30:(300,'d')},{})
        self.assertEqual(result['ready']['bytes'],0)
        self.assertEqual(result['blocked'],['A','B','C','D'])
        self.assertIsNone(next(r for r in result['bindings'] if r['compiled']==20)['basis'])

    def test_readonly_evidence_is_local_to_one_body(self):
        a=(10,100)
        result=opportunities([body('A',1,10,a),body('B',2,11,a)],{},{},{'A':{a}})
        self.assertEqual(result['ready']['symbols'],['A'])
        self.assertEqual(result['bindings'][0]['alone']['symbols'],['B'])


if __name__=='__main__': unittest.main()
