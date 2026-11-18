"""Inspect several native addresses from one checked recovery evidence snapshot."""
import argparse
import copy
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'tools'))
from candidate_evidence import Packet, summary_text


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('addresses', nargs='+', type=lambda value: int(value, 0),
                        help='Native VA in decimal or 0x-prefixed hexadecimal, in display order')
    parser.add_argument('--repo', type=Path, default=ROOT)
    parser.add_argument('--remote', default='origin')
    parser.add_argument('--main', default='main')
    parser.add_argument('--attempt-report', action='append', default=[])
    parser.add_argument('--journal', action='append', default=[])
    parser.add_argument('--attempt-archive', action='append', default=[])
    parser.add_argument('--format', choices=('summary', 'json'), default='summary')
    args = parser.parse_args(argv)
    packet = Packet(args.repo, remote=args.remote, main=args.main)
    packet.add_attempts(args.attempt_report, args.journal)
    packet.add_archives(args.attempt_archive)
    reports = []
    for va in args.addresses:
        # A missing candidate source belongs only to this address's evidence.
        query = copy.copy(packet)
        query.gaps = list(packet.gaps)
        reports.append(query.query(va=va))
    if args.format == 'json':
        print(json.dumps(reports, ensure_ascii=False, indent=2))
    else:
        print('\n\n'.join(summary_text(report) for report in reports))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
