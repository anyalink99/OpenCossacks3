"""Index <=32-byte straight-line RTTI methods missing from the Ghidra inventory.

Requires concrete pointers, executable storage, no overlap and full RET decode.
Never changes Ghidra. Optional call-bearing bodies establish ownership only:
call targets are neither followed nor proven. Branches remain unresolved.
"""
import argparse
from bisect import bisect_right
from collections import defaultdict
import json
import capstone
from inventory import ROOT, TARGET, image, save

KINDS = {'dynamic_message','published_method','vmt_slot','property_getter','property_setter'}


def main(args=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--calls',action='store_true',help='Index bounded linear callers; not callee/source proof')
    options = parser.parse_args(args)
    pe, _ = image()
    index = json.loads((ROOT/'.local/native_ranges.json').read_text())
    metadata = json.loads((ROOT/'reference/delphi_metadata.json').read_text())
    if index['snapshot']['sha256'] != TARGET or metadata['input_sha256'] != TARGET:
        raise RuntimeError('Snapshot and metadata hashes differ from the pinned binary')
    sections = [(pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress, pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+min(s.Misc_VirtualSize,s.SizeOfRawData))
                for s in pe.sections if s.Characteristics & 0x20000000]
    facts = defaultdict(list)
    for row in metadata['entrypoints']:
        if row['kind'] in KINDS and any(lo <= row['address'] < hi for lo,hi in sections):
            facts[row['address']].append(row)
    intervals = sorted((a,b) for f in index['snapshot']['functions'] for a,b in f['chunks'])
    merged = []
    for lo,hi in intervals:
        if merged and lo <= merged[-1][1]:
            merged[-1][1] = max(merged[-1][1],hi)
        else:
            merged.append([lo,hi])
    starts = [i[0] for i in merged]
    decoder = capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    decoder.detail = True
    added, deferred = [], []
    fact_starts = sorted(facts)
    for address, evidence in sorted(facts.items()):
        if str(address) in index['ranges']:
            continue
        prior = bisect_right(starts,address)-1
        if prior >= 0 and address < merged[prior][1]:
            deferred.append({'address':address,'reason':'shared entry inside existing owned function'})
            continue
        containing = next(s for s in sections if s[0] <= address < s[1])
        bound = min(address+32,containing[1])
        next_fact = bisect_right(fact_starts,address)
        if next_fact < len(fact_starts):
            bound = min(bound,fact_starts[next_fact])
        next_interval = bisect_right(starts,address)
        if next_interval < len(starts):
            bound = min(bound,starts[next_interval])
        body = []
        for instruction in decoder.disasm(pe.get_data(address-pe.OPTIONAL_HEADER.ImageBase,bound-address),address):
            if instruction.group(capstone.CS_GRP_JUMP) or (instruction.group(capstone.CS_GRP_CALL) and not options.calls) or instruction.mnemonic in ('int','int3','hlt','ud2','iret','iretd'):
                break
            body.append(instruction)
            if instruction.group(capstone.CS_GRP_RET):
                end = instruction.address+instruction.size
                if any(address < hi and lo < end for lo,hi in intervals):
                    break
                name = '_RTTI_{:08X}'.format(address)
                function = {'ea':address,'end':end,'size':end-address,'name':name,'chunks':[[address,end]],
                            'library':False,'import_thunk':False,
                            'returns':[[instruction.address,int(instruction.op_str,0) if instruction.op_str else 0]],
                            'instructions':[[i.address,i.size] for i in body],
                            'origin':('undelphi_method_pointer_and_bounded_linear_caller'
                                      if any(i.group(capstone.CS_GRP_CALL) for i in body)
                                      else 'undelphi_method_pointer_and_linear_ret_decode'),
                            'entry_evidence':evidence}
                index['snapshot']['functions'].append(function)
                index['ranges'][str(address)]={'name':name,'chunks':[{'start':address,'end':end}]}
                intervals.append((address,end))
                added.append({'address':address,'size':end-address,'facts':evidence})
                break
        if str(address) not in index['ranges']:
            deferred.append({'address':address,'reason':'not a proven small straight-line RET body'})
    save('.local/native_ranges.json',index)
    for f in index['snapshot']['functions']:
        f.pop('instructions',None)
    save('reference/native_ranges.json',index)
    all_functions = [{'address':f['ea'],'size':f['size'],'facts':f['entry_evidence']}
                     for f in index['snapshot']['functions'] if f.get('origin','').startswith('undelphi_method_pointer_and_')]
    save('reference/rtti_supplement.json',{'input_sha256':TARGET,
         'method':'RTTI pointers, executable storage, full <=32-byte linear RET decode, no overlap; callers prove ownership only',
         'functions':all_functions,'last_added':added,'deferred':deferred})
    print('RTTI supplement: {} additional functions, {} bytes; {} deferred'.format(len(added),sum(r['size'] for r in added),len(deferred)))
    return 0


if __name__ == '__main__':
    main()
