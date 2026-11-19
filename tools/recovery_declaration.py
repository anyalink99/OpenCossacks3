"""Emit an evidence-selected Delphi declaration from an ordered member list."""
import argparse
import json
import re
from pathlib import Path


def emit(spec):
    name = spec['name']
    form = spec['form']
    if not re.fullmatch(r'[a-zA-Z_]\w*', name) or not re.fullmatch(
            r'packed record|record|class\([a-zA-Z_]\w*(?:\.[a-zA-Z_]\w*)?\)', form):
        raise ValueError('Invalid Pascal type header')
    lines = [f'{name} = {form}']
    for member in spec['members']:
        if isinstance(member, dict):
            field, width = member['padding'], member['bytes']
            if not re.fullmatch(r'[a-zA-Z_]\w*', field) or type(width) is not int or width <= 0:
                raise ValueError('Invalid explicit padding')
            member = f'{field}: array[0..{width-1}] of Byte;'
        if not isinstance(member, str) or '\n' in member or '\r' in member or not member.strip():
            raise ValueError('Expected one declaration line')
        lines.append('  ' + member)
    return '\n'.join([*lines, 'end;'])


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('spec', type=Path)
    parser.add_argument('name', help='Declaration key in the JSON specification')
    args = parser.parse_args(argv)
    print(emit(json.loads(args.spec.read_bytes())[args.name]))


if __name__ == '__main__':
    main()
