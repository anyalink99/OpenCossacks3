"""python -m unittest test_drop"""
import unittest

import drop


class Answers(unittest.TestCase):
    def test_words(self):
        a = {'mode': '1', 'stage': '2', 'pause': 'True', 'server': 'True', 'online': 'True', 'clients': '2', 'players': '0:7:2:True:False:True;1:8:0:False:True:False;'}
        self.assertEqual(drop.short(a), 'plays, stage 2, PAUSED, is host, 2 clients, p0 lost left not connected, p1 unknown')
        self.assertEqual(drop.short(None), 'no answer')
        self.assertEqual(drop.short({'ended': 'yes'}), 'program ended')

    def test_the_original_has_no_such_fields(self):
        a = {'mode': '1', 'stage': '2', 'clients': '3', 'players': '0:7:0:False:-:-;'}
        self.assertEqual(drop.short(a), 'plays, stage 2, 3 clients')

    def test_who_is_wrongly_lost(self):
        said = {1: 'plays, 2 clients, p0 lost left, p2 lost left', 2: 'plays, p0 lost left, p2 lost left', 3: 'plays, is host, p0 lost left, p4 lost'}
        self.assertEqual(drop.wrongly(said, {0}, {'4'}), {2: [1, 2]})


if __name__ == '__main__':
    unittest.main()
