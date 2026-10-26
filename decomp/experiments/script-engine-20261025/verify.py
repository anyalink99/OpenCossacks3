"""Fresh static verification of the ds/x64 identification evidence, no game launch."""
import argparse
import json
from pathlib import Path
import struct

from collect import OUT, ROOT, TARGET, fingerprint


def require(condition, message):
    if not condition:
        raise ValueError(message)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archives', type=Path)
    parser.add_argument('--dream-directory', type=Path)
    args = parser.parse_args()
    fresh = fingerprint()
    require(fresh == json.loads((OUT / 'fingerprint.json').read_bytes()), 'Fresh fingerprint differs')
    require(fresh['machine'] == 0x14C, 'Expected IA-32 executable')
    classes = {c['name']: c for c in fresh['classes']}
    require(classes['TDSList']['parent_name'] == 'TPersistentObjectList', 'Persistence dependency differs')
    require(classes['TDSPasTokenizer']['parent_name'] == 'TDSTokenizer', 'Pascal tokenizer family differs')
    require(classes['TX64_Tokenizer']['parent_name'] == 'TDSTokenizer', 'Assembler tokenizer family differs')
    require(classes['TDSCompiler']['size'] == 44 and classes['TDSProgram']['size'] == 128,
            'Observed compiler/program sizes changed')
    vmt_method = next(v for v in classes['TDSProgram']['virtual_methods'] if v['offset'] == 0x54)
    require(vmt_method['address'] == 0x51F8A8, 'Program buffer installation VMT slot changed')
    import pefile
    pe = pefile.PE(str(ROOT / 'decomp/game/cossacks.exe'))
    actual_slot = struct.unpack('<I', pe.get_data(classes['TDSProgram']['vmt'] + 0x54 - pe.OPTIONAL_HEADER.ImageBase, 4))[0]
    require(actual_slot == vmt_method['address'], 'Native VMT bytes disagree with metadata')
    for classname, offset, entry in [('TDSManager', 0x4C, 0x534F30), ('TDSCompiler', 0x1C, 0x52F5C8)]:
        slot = struct.unpack('<I', pe.get_data(classes[classname]['vmt'] + offset - pe.OPTIONAL_HEADER.ImageBase, 4))[0]
        require(slot == entry, 'Native class method identity differs: ' + classname)
    code = {f['entry']: f for f in fresh['code_evidence']}
    calls = {entry: {i['direct_call_target'] for c in f['chunks'] for i in c['instructions'] if 'direct_call_target' in i}
             for entry, f in code.items()}
    expected_edges = {
        '00534F30': {'00517364', '0052F4D4', '005301BC'},
        '005301BC': {'0052E7BC'},
        '0052E7BC': {'0052D984', '0052E2F0'},
        '0052E2F0': {'0052DA48', '0052DE34'},
        '0051F8A8': {'0051F140', '0051F148'},
        '0051F148': {'00408234', '004081CC', '00408454'},
    }
    for caller, callees in expected_edges.items():
        require(callees <= calls[caller], 'Missing observed call edges from ' + caller)
    require(code['0051F140']['chunks'][0]['instructions'][0]['bytes'] == 'b840000000',
            'Expected executable/read/write protection constant 0x40')
    api = {x['va']: x['name'] for x in fresh['win32_api_thunks']}
    require(api == {'00408234': 'GetCurrentProcess', '004081CC': 'FlushInstructionCache', '00408454': 'VirtualProtect'},
            'Native import identities differ')
    names = {x['text'] for x in fresh['permanent_ansi_literals_in_window']}
    require('x64 Compiler' in names and 'global' in names and 'args' in names, 'Distinctive native literals missing')
    locks = json.loads((OUT / 'candidates.lock.json').read_bytes())['candidates']
    comparison = json.loads((OUT / 'candidate-comparison.json').read_bytes())
    require({c['archive_sha256'] for c in comparison['candidates']} == {c['sha256'] for c in locks},
            'Candidate report and locked inputs disagree')
    for row in comparison['candidates']:
        require(not row['native_class_name_matches'] and not row['native_unit_name_matches'] and not row['rare_marker_matches'],
                'Candidate result changed; revisit the attribution rather than asserting no match')
    if args.archives:
        from compare_candidates import compare
        require(compare(args.archives) == comparison, 'Fresh source archive comparison differs')
    from inspect_dream import inventory, analyze, UNPACKED_SHA, DEMO_ZIP_SHA
    independently_parsed = {r['name']: r for r in inventory((ROOT / 'decomp/game/cossacks.exe').read_bytes())}
    for name, native in classes.items():
        parsed = independently_parsed[name]
        require((parsed['vmt'], parsed['size'], parsed['parent_name']) ==
                (f"{native['vmt']:08X}", native['size'], native['parent_name']),
                'Independent VMT scanner disagrees: ' + name)
    dream = json.loads((OUT / 'dream-demo.json').read_bytes())
    require(dream['unpacked_exe_sha256'] == UNPACKED_SHA and dream['demo_zip_sha256'] == DEMO_ZIP_SHA,
            'Dream demo input pins differ')
    require(dream['independent_game_class_crosschecks'] == len(classes) and not dream['demo_executed'],
            'Unexpected Dream demo evidence scope')
    require([r['demo']['name'] for r in dream['common_native_names']] == ['TDSUnit'], 'Dream common names changed')
    common = dream['common_native_names'][0]
    require((common['demo']['size'], common['demo']['parent_name']) == (40, 'TObject') and
            (common['game']['size'], common['game']['parent_name']) == (56, 'TDSTypeBase'),
            'Observed TDSUnit layout mismatch differs')
    if args.dream_directory:
        require(analyze(args.dream_directory / 'ScrDemo.unpacked.exe') == dream, 'Fresh Dream demo comparison differs')
    print(json.dumps({'binary_sha256': TARGET, 'native_fingerprint': 'fresh_match',
                      'code_path_edges_checked': sum(map(len, expected_edges.values())),
                      'source_archives_rescanned': bool(args.archives),
                      'dream_demo_rescanned': bool(args.dream_directory),
                      'independent_native_class_crosschecks': len(classes),
                      'runtime_tested': False, 'source_coverage_added': 0,
                      'scope': 'Native compiler mechanism confirmed; vendor/version/original source not identified'}, indent=2))


if __name__ == '__main__':
    main()
