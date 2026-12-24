"""What do the copies of one match write into their logs that those of another do not?

  python logdiff.py A,B,... C,D,...      lines of the matches C, D that A, B do not have, and the other way

A line counts without its numbers, handles and paths, so that "goHnd=64168224" and "goHnd=1092342368" are one line. The
questions of the stand itself (FileStreamExists of bot.script and the answer files) are left out.
"""
import re
import sys
from collections import Counter
from pathlib import Path

RAW = Path(__file__).resolve().parents[3] / '.local' / 'port' / 'net' / 'desync'

STAND = re.compile(r'FileStreamExists|DeleteFileStream|bot\.script|bench')


def shape(line):
    """the line without what differs from run to run; '' for a line of the stand"""
    line = line.strip()
    if not line or STAND.search(line):
        return ''
    line = re.sub(r'^([A-Z]+)\|\s*\d+\s*\|', r'\1|', line)
    line = re.sub(r"[A-Za-z]:\\\S*", '<path>', line)
    line = re.sub(r'\b[0-9A-Fa-f]{16,}\b', '<sum>', line)
    return re.sub(r'-?\d+([.,]\d+)?(E[-+]?\d+)?', '#', line)


def shapes(texts):
    """{shape: [how often in the log of every copy]}"""
    out = {}
    for i, t in enumerate(texts):
        for s, n in Counter(filter(None, map(shape, t.splitlines()))).items():
            out.setdefault(s, [0] * len(texts))[i] = n
    return out


def differ(a, b, times=3):
    """lines of B alone, lines of A alone, lines of both that one side has TIMES as often: [(shape, counts A, counts B)]"""
    new = [(s, [], n) for s, n in b.items() if s not in a]
    gone = [(s, n, []) for s, n in a.items() if s not in b]
    more = [(s, a[s], n) for s, n in b.items()
            if s in a and max(sum(n) / len(n), sum(a[s]) / len(a[s])) > times * min(sum(n) / len(n), sum(a[s]) / len(a[s]))]
    return new, gone, more


def read(names):
    out = []
    for n in names:
        for p in sorted((RAW / ('m-' + n)).glob('log?.txt')):
            out.append(p.read_bytes().decode('cp1251', 'replace'))
    return out


def main(argv):
    a, b = (shapes(read(x.split(','))) for x in argv[:2])
    for title, rows in zip(('only in the second', 'only in the first', 'three times as often in one of them'), differ(a, b)):
        print('==', title, len(rows))
        for s, x, y in sorted(rows, key=lambda r: -max(r[1] + r[2])):
            print('  ', x or '-', y or '-', s[:230])


if __name__ == '__main__':
    main(sys.argv[1:])
