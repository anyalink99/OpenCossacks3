"""Run an unchanged frozen proof. Diagnose DCC link layout variation on failure."""
import hashlib
import json
from pathlib import Path
import runpy
import sys
import traceback

SYNEDIT = {'pascal-synedit78', 'pascal-synedit79', 'pascal-synfind'}
VARIANT = 79


def frozen_bodies(report):
    rows = {}
    for row in report['functions']:
        source = row.get('source')
        path = source.get('path', '') if isinstance(source, dict) else ''
        carrier = path.partition('/')[0]
        if carrier not in SYNEDIT or not isinstance(row.get('code'), str):
            continue
        code = bytes.fromhex(row['code'])
        if code and len(code) == row['size'] and hashlib.sha256(code).hexdigest() == row.get('compiled_sha256'):
            rows[row['va']] = carrier, row['compiled_va'], code
    return rows


def diagnose(error, bodies):
    for frame, _ in traceback.walk_tb(error.__traceback__):
        values = frame.f_locals
        rows = values.get('rows')
        if isinstance(rows, list):
            for row in rows:
                if not isinstance(row, dict) or row.get('va') not in bodies or not isinstance(row.get('code'), str):
                    continue
                _, va, code = bodies[row['va']]
                if row.get('compiled_va') != va or bytes.fromhex(row['code']) != code:
                    return row['va'], va, row.get('compiled_va')
        # Some VMT checks reject the alternate layout before a report is
        # assembled. Inspect only the freshly compiled PE of the same carrier.
        slug = values.get('slug')
        image = values.get('c')
        if not isinstance(slug, str) or slug not in SYNEDIT or not hasattr(image, 'OPTIONAL_HEADER'):
            continue
        for native, (carrier, va, code) in bodies.items():
            if carrier == slug and image.get_data(va-image.OPTIONAL_HEADER.ImageBase, len(code)) != code:
                return native, va, None
    return None


def main():
    script, report = map(Path, sys.argv[1:])
    script = script.resolve()
    bodies = frozen_bodies(json.loads(report.read_bytes()))
    sys.argv = [str(script)]
    sys.path[0] = str(script.parent)
    try:
        runpy.run_path(str(script), run_name='__main__')
    except Exception as error:
        difference = diagnose(error, bodies)
        if difference is None:
            raise
        traceback.print_exc()
        native, old, new = difference
        print('Fresh SynEdit artifact differs at native', hex(native), 'pinned compiled VA', hex(old),
              'new compiled VA', hex(new) if new is not None else 'not established', flush=True)
        return VARIANT
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
