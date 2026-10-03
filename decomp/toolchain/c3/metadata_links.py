"""Join RTTI entrypoint facts to hash-checked Ghidra functions, retaining ambiguity."""
from collections import defaultdict
import json
from inventory import ROOT, TARGET, image, save


def main():
    image()
    metadata = json.loads((ROOT/'reference/delphi_metadata.json').read_text())
    index = json.loads((ROOT/'reference/native_ranges.json').read_text())
    if metadata['input_sha256'] != TARGET or index['snapshot']['sha256'] != TARGET:
        raise RuntimeError('Metadata and Ghidra inventory must target the pinned binary')
    functions = {f['ea']:f for f in index['snapshot']['functions']}
    facts = defaultdict(list)
    for row in metadata['entrypoints']:
        facts[row['address']].append(row)
    rows = []
    for address, hints in sorted(facts.items()):
        units = sorted({h['unit'] for h in hints if h['unit']})
        native = functions.get(address)
        rows.append({'address':address, 'native_function':native['name'] if native else None,
                     'native_size':native['size'] if native else None,
                     'candidate_units':units, 'ambiguous_unit':len(units)>1,
                     'facts':hints})
    modules = metadata['package']['contains'] if metadata.get('package') else []
    result = {'input_sha256':TARGET, 'modules':modules, 'entrypoints':rows,
              'method':'RTTI hints only; inherited/shared implementations retain all candidate units',
              'counts':{'modules':len(modules), 'classes':len(metadata['classes']),
                        'forms':len(metadata['forms']), 'entrypoint_facts':len(metadata['entrypoints']),
                        'unique_addresses':len(rows), 'known_function_entries':sum(r['native_function'] is not None for r in rows),
                        'ambiguous_units':sum(r['ambiguous_unit'] for r in rows)}}
    save('reference/metadata_links.json', result)
    print(json.dumps(result['counts'], indent=2))
    return 0


if __name__ == '__main__':
    main()
