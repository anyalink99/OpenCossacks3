"""Forecast the fast-classes-103 terminals helper's MAP requirements from a proposed DPR."""
import argparse
import hashlib
import json
from pathlib import Path, PureWindowsPath
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
CUTOFF = '41b091c7b4f0d1b556c38a738213cad5a5a3a798'
HELPER = 'decomp/experiments/fast-classes-103/'
REFERENCE = 'decomp/recovered/pascal-fast-classes-103/RTLProbe103.dpr'
HELPER_SHA = '33820ae81e776a1136d4b663996c670f4fd7e3cd7c1d212264b95392f665f018'
sys.path.insert(0, str(HERE.parent/'precompile-ranking-20261118'))
from lookup_refusal import read_blobs

IDENT = r'[a-z_]\w*'
UNIT = IDENT + r"(?: in '(?:''|[^'])*')?"
# Only unconditional, exported Keep routines assigning consecutive slots are supported.
PREFIX = rf'library {IDENT} ; uses {UNIT}(?: , {UNIT})* ; var refs : array \[ 0 \.\. '
SUFFIX = r' end ; exports keep ; begin end \.'
LAYOUT = PREFIX + r'(?P<last>\d+) \] of tclass ; procedure keep ; begin (?P<body>.+)' + SUFFIX
ASSIGN = r'refs \[ (\d+) \] := (' + IDENT + r') ;'


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def lex(raw):
    tokens = []
    for token in re.findall(r"'(?:''|[^'])*'|//[^\r\n]*|\{[^}]*\}|\(\*.*?\*\)|\.\.|:=|\w+|[^\s]",
                            raw.decode('cp1252'), re.S):
        if token.startswith(('{$', '(*$')):
            raise ValueError('Conditional or compiler directive in DPR')
        if not token.startswith(('//', '{', '(*')):
            tokens.append(token if token.startswith("'") else token.lower())
    return ' '.join(tokens)


def keep(raw):
    normalized = lex(raw)
    match = re.fullmatch(LAYOUT, normalized)
    require(match, 'Unsupported DPR or Keep procedure')
    assignments = list(re.finditer(ASSIGN, match['body']))
    require(' '.join(m[0] for m in assignments) == match['body'], 'Unsupported Keep statement')
    require(len(assignments) == int(match['last'])+1 and all(int(m[1])==i for i,m in enumerate(assignments)),
            'Keep slots must be consecutive and fully initialized')
    classes = [m[2] for m in assignments]
    require(len(set(classes)) == len(classes), 'Duplicate Keep class')
    return classes, match


def reference():
    paths = [HELPER+'build.py', HELPER+'historical-boundaries.json', HELPER+'proof.json', REFERENCE]
    old = read_blobs(CUTOFF, paths, False)
    # This exact terminals() indexes names[symbol] for every historical boundary.
    # The catalog, VMT and ABI loops in the same helper have optional lookups.
    require(sha(old[paths[0]]) == HELPER_SHA and sha((ROOT/paths[0]).read_bytes()) == HELPER_SHA,
            'Unsupported terminals helper revision')
    proof = json.loads(old[paths[2]])
    require(sha(old[REFERENCE]) == proof['sources']['RTLProbe103.dpr'], 'Unproved reference DPR')
    required = json.loads(old[paths[1]])
    require(required == json.loads((ROOT/paths[1]).read_bytes()), 'Live MAP requirements differ from reference')
    return dict(classes=keep(old[REFERENCE])[0], required=list(required),
                unit_sha256=proof['sources']['Classes.pas'],
                inputs={path:sha(raw) for path,raw in old.items()})


def forecast(dpr, ref):
    raw = dpr.read_bytes()
    classes, match = keep(raw)
    # Check the main unit used by both archived carriers, independently of their MAPs.
    uses = re.findall(r"\bclasses in '([^']+)'", match.string.partition(' ; var refs ')[0])
    require(len(uses) == 1, 'Expected explicit Classes source')
    relative = PureWindowsPath(uses[0])
    require(not relative.drive and not relative.root, 'Expected relative Classes source')
    unit = dpr.parent.joinpath(*relative.parts).resolve()
    require(sha(unit.read_bytes()) == ref['unit_sha256'], 'Classes.pas differs from proved carrier')
    missing_roots = [cls for cls in ref['classes'] if cls not in classes]
    warnings = {}
    for symbol in ref['required']:
        parts = symbol.lower().split('.')
        if len(parts) == 3 and parts[0] == 'classes' and parts[1] in missing_roots:
            warnings[symbol] = parts[1]
    proposed = classes + missing_roots
    body = ' '.join(f'refs [ {i} ] := {cls} ;' for i,cls in enumerate(proposed))
    text = match.string
    corrected = (text[:match.start('last')] + str(len(proposed)-1)
                 + text[match.end('last'):match.start('body')] + body + text[match.end('body'):])
    return dict(profile='fast-classes-103.terminals', cutoff=CUTOFF, reference_inputs=ref['inputs'],
                dpr_sha256=sha(raw), required_symbols=ref['required'], warning_by_symbol=warnings,
                keep_classes=classes, append_reference_classes=missing_roots,
                proposed_dpr_tokens_sha256=sha(corrected.encode()), compiler_launches=0)


def main(argv):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--dpr', required=True, type=Path)
    parser.add_argument('--producer', type=Path, help='Check this producer before applying the helper profile')
    parser.add_argument('--rtl-archive', type=Path, help='Refine warnings from the saved RTLProbe103 VMTs and instructions')
    parser.add_argument('--property-tables',action='store_true',help='Trace bounded case tables and unit startup roots')
    args = parser.parse_args(argv)
    if args.property_tables and not args.rtl_archive:
        parser.error('--property-tables requires --rtl-archive')
    if args.rtl_archive and not args.producer:
        parser.error('--rtl-archive requires --producer')
    if args.producer:
        from map_reachability import applies
        if not applies(args.producer):
            print(json.dumps(dict(applicable=False,required_symbols=[],warning_by_symbol={},
                                  producer_sha256=sha(args.producer.read_bytes()),compiler_launches=0)))
            return 0
    ref = reference()
    result = forecast(args.dpr, ref)
    if args.rtl_archive:
        from map_reachability import ReferenceGraph, refine, check_units
        check_units(args.dpr)
        if args.property_tables:
            from property_tables import PropertyGraph, plan
            result = plan(result,PropertyGraph(args.rtl_archive,ref))
        else:
            result = refine(result, ReferenceGraph(args.rtl_archive, ref))
    print(json.dumps(result, indent=2))
    return 0


if __name__ == '__main__':
    try:
        sys.exit(main(sys.argv[1:]))
    except (OSError, ValueError) as exc:
        sys.exit('MAP preflight unavailable: '+str(exc))
