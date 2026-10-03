"""Fresh matching evidence; metadata discovery is never source-code recovery."""
import argparse
import hashlib
import json
import subprocess
import sys

import pefile

from inventory import ROOT, TARGET, image, save
from rtl_catalog import cfg


def digest(data):
    return hashlib.sha256(data).hexdigest()


def union_size(intervals):
    merged = []
    for lo, hi in sorted(intervals):
        if hi <= lo:
            raise ValueError('Invalid native byte interval')
        if merged and lo <= merged[-1][1]:
            merged[-1][1] = max(merged[-1][1], hi)
        else:
            merged.append([lo, hi])
    return sum(hi-lo for lo, hi in merged)


def recovered(session):
    if session.get('scope') != 'all_recovered_bodies':
        raise ValueError('Progress requires a fresh comparison of every recovered body')
    rows = session['functions']
    addresses = [row['address'] for row in rows]
    if len(set(addresses)) != len(addresses):
        raise ValueError('Duplicate recovered function comparison')
    exact = [row for row in rows if row['comparison']['exact'] is True]
    return {'compared_bodies':len(rows), 'exact_bodies':len(exact),
            'exact_native_bytes':sum(row['comparison']['original_bytes'] for row in exact),
            'raw_equal_bytes':sum(row['comparison']['raw_equal'] for row in exact),
            'scope':'Recovered implementations only; not all indexed functions'}, exact


def validate_library(catalog, pe):
    if catalog['input_sha256'] != TARGET:
        raise ValueError('Library catalog belongs to a different reference binary')
    inputs = [('.local/build/LibraryProbe/LibraryProbe.exe','probe_sha256'),
              ('probes/LibraryProbe.dpr','probe_source_sha256'),
              ('.local/toolchains/original/DCC32.EXE','compiler_sha256')]
    for name, key in inputs:
        if digest((ROOT/name).read_bytes()) != catalog[key]:
            raise ValueError('Stale library evidence: {}; run python decomp.py rtl'.format(name))
    probe = pefile.PE(str(ROOT/inputs[0][0]))
    image_ranges = [(pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,
                     pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize)
                    for s in pe.sections]
    matches = catalog['matches']
    addresses = [int(row['address'],16) for row in matches]
    if len(set(addresses)) != len(addresses):
        raise ValueError('Duplicate library body proof')
    for row in matches:
        if row['proof'] != 'raw_and_complete_reference_free_cfg':
            raise ValueError('Unsupported library proof kind')
        address, size = int(row['address'],16), row['size']
        code = pe.get_data(address-pe.OPTIONAL_HEADER.ImageBase,size)
        rebuilt = probe.get_data(row['probe_address']-probe.OPTIONAL_HEADER.ImageBase,size)
        if len(code) != size or code != rebuilt or digest(code) != row['code_sha256']:
            raise ValueError('Library body proof no longer matches: '+row['symbol'])
        complete, references = cfg(code,address,image_ranges)
        if not complete or references:
            raise ValueError('Library body is not reference-free: '+row['symbol'])
    return matches


def main(args):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--json',action='store_true',help='Only emit machine-readable progress')
    options = parser.parse_args(args)
    pe, native = image()
    # This command deliberately reruns matching. Cached per-function reports
    # can refer to source that has changed or has since failed to compile.
    result = subprocess.run([sys.executable,str(ROOT/'decomp.py'),'match'],cwd=ROOT,
                            capture_output=True,text=True,encoding='utf-8',errors='replace')
    if result.returncode not in (0,1):
        raise RuntimeError('Fresh comparison failed:\n'+result.stdout+result.stderr)
    session = json.loads((ROOT/'.local/match/session.json').read_text())
    if session['reference_sha256'] != TARGET:
        raise ValueError('Matching session belongs to a different reference binary')
    source, exact = recovered(session)
    catalog = json.loads((ROOT/'reference/library_matches.json').read_text())
    library = validate_library(catalog,pe)
    rebuilt = (ROOT/'.local/build/project/Cossacks.exe').read_bytes()
    if digest(rebuilt) != session['rebuilt_sha256']:
        raise ValueError('Project executable changed after comparison')
    metadata = json.loads((ROOT/'reference/delphi_metadata.json').read_text())
    index = json.loads((ROOT/'reference/native_ranges.json').read_text())
    if metadata['input_sha256'] != TARGET or index['snapshot']['sha256'] != TARGET:
        raise ValueError('Native discovery artifacts belong to a different binary')
    source_intervals = [(row['address'],row['address']+row['comparison']['original_bytes']) for row in exact]
    library_intervals = [(int(row['address'],16),int(row['address'],16)+row['size']) for row in library]
    evidence = {
        'schema':1,'input_sha256':TARGET,
        'discovery':{'classes':len(metadata['classes']),'forms':len(metadata['forms']),
                     'package_units':len(metadata['package']['contains']),
                     'entrypoint_facts':len(metadata['entrypoints']),
                     'indexed_function_entries':len(index['snapshot']['functions']),
                     'scope':'Metadata/index entries, not recovered source bodies; inventory may be incomplete'},
        'recovered_source':source,
        'stock_library':{'literal_exact_bodies':len(library),
                         'literal_exact_native_bytes':union_size(library_intervals),
                         'identity_only_entries':len(catalog.get('identities',[])),
                         'scope':'Linked stock DCU bodies, not rebuilt RTL source; identity-only entries do not count as body proof'},
        'proven_native_byte_union':union_size(source_intervals+library_intervals),
        'whole_file':{'identical':native == rebuilt,'reference_bytes':len(native),
                      'rebuilt_bytes':len(rebuilt),'rebuilt_sha256':digest(rebuilt)},
        'scope':'Partial matching workbench. Byte-union evidence is not a runnable game or whole-file coverage.',
        'session':session,
    }
    save('.local/progress.json',evidence)
    if options.json:
        print(json.dumps(evidence,ensure_ascii=True,indent=2))
    else:
        print('Discovery: {classes} classes, {forms} forms, {package_units} package units; {indexed_function_entries} indexed function entries (not recovered bodies).'.format(**evidence['discovery']))
        print('Recovered Pascal: {exact_bodies}/{compared_bodies} bodies exact, {exact_native_bytes} native bytes.'.format(**source))
        print('Stock DCUs: {} literal exact bodies, {} native bytes; {} identity-only entries excluded.'.format(len(library),union_size(library_intervals),len(catalog.get('identities',[]))))
        print('Proven native byte union: {}. Whole-file identical: {} ({} vs {} bytes).'.format(evidence['proven_native_byte_union'],native==rebuilt,len(native),len(rebuilt)))
        print('Partial workbench, not a playable game. Evidence: .local/progress.json')
    return 0 if result.returncode == 0 else 1
