"""python -m unittest test_weak: the limit of a weak copy, tried on a program of its own"""
import subprocess
import sys
import time
import unittest

import psutil

import weak


class Weak(unittest.TestCase):
    def test_numbers(self):
        self.assertEqual(weak.rate(50, 10), 500)
        self.assertEqual(weak.rate(0.001, 64), 1)
        self.assertEqual(weak.parse('1:40:3,2:60'), [(1, 40.0, 3), (2, 60.0, 2)])
        self.assertEqual(weak.parse(''), [])

    def test_a_program_gets_no_more(self):
        p = subprocess.Popen([sys.executable, '-c', 'while True: pass'])
        try:
            weak.limit(p.pid, 30, 1)
            q = psutil.Process(p.pid)
            time.sleep(.5)
            a, t = q.cpu_times(), time.time()
            time.sleep(2)
            b, u = q.cpu_times(), time.time()
            used = (b.user + b.system - a.user - a.system) / (u - t)
            self.assertLess(used, .5)
            self.assertGreater(used, .1)
            self.assertEqual(len(q.cpu_affinity()), 1)
        finally:
            p.kill()
            p.wait()


if __name__ == '__main__':
    unittest.main()
