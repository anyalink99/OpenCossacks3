"""Generate the scrollbar comparison zero before strict mixed assembly/replay.

The unchanged source-data frontend also supplies EPSILON2. No function body,
checker or installed project descriptor is replaced. This route owns one extra
four-byte read-only literal, not arbitrary data or a configurable clamp policy.
"""
import argparse
import copy
import json
import sys
from pathlib import Path

if sys.flags.optimize:raise RuntimeError('Scroll data requires enabled assertions')

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
UNIT='pascal-gui-scroll-data'
VA=0x5A8D18
OFFSET=0x1A8118
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
import source_data as prior
from library_batch import map_entries
from fixed_image import pascal_sets

require=prior.require
sha=prior.sha
write_json=prior.write_json
MASKED='c8c6d2d0069df4087a3a3b7e36aef7d0490858a83a336404479a70ebd3bcf644'


def masked_input(project):
    manifest=json.loads((project/'project.json').read_bytes())
    data=bytearray((project/'opaque.bin').read_bytes())
    require(len(data)==manifest['original_size'],'Opaque size changed')
    data[OFFSET:OFFSET+4]=bytes(4)
    ep=prior.EXPECTED['file_offset']
    data[ep:ep+4]=bytes(4)
    require(sha(data)==MASKED,'Opaque changed outside the two source-owned slots')
    pe=prior.pefile.PE(data=bytes(data),fast_load=True)
    rva=VA-pe.OPTIONAL_HEADER.ImageBase
    sections=[s for s in pe.sections if s.VirtualAddress<=rva and
              rva+4<=s.VirtualAddress+min(s.Misc_VirtualSize,s.SizeOfRawData)]
    require(len(sections)==1 and sections[0].Characteristics & 0x20000000
            and not sections[0].Characteristics & 0x80000000,'Expected read-only CODE literal')
    require(pe.get_offset_from_rva(rva)==OFFSET,'Literal VA/file offset mismatch')
    pe.parse_data_directories(directories=[prior.pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
    for block in getattr(pe,'DIRECTORY_ENTRY_BASERELOC',[]):
        for entry in block.entries:
            require(not entry.type or not(rva<entry.rva+4 and entry.rva<rva+4),'Literal overlaps relocation')
    owners=[c for c in manifest['chunks'] if c['file_offset']<=OFFSET and OFFSET+4<=c['file_offset']+c['size']]
    require(len(owners)==1 and owners[0]['source']=='asm/00_005a1012.asm','Literal ASM owner changed')
    owner=owners[0]
    assembly=(project/owner['source']).read_bytes()
    require(sha(assembly)==owner['source_sha256'],'ASM owner changed')
    # This exact original directive reads our staged opaque input, not an incbin
    # from a second original image. Keep the directive and its surrounding bytes.
    require(assembly.count(b'opaque 0x7d04, 0x1a8116, 0x86')==1,'Literal opaque directive changed')
    for layer in pascal_sets(manifest):
        for f in layer['functions']:
            require(not(OFFSET<f['file_offset']+f['size'] and f['file_offset']<OFFSET+4),
                    'Literal overlaps accepted function')
    return data,manifest


def settings(manifest):
    cfg=copy.deepcopy(manifest['pascal'])
    cfg.update(source_directory=UNIT,entry_point='ScrollBoundsProbe.dpr',output_image='ScrollBoundsProbe.dll')
    return cfg


def compile_zero(project,allow_changes=False):
    frozen=json.loads((HERE/'inputs-sha256.json').read_bytes())
    for filename in ('ScrollBounds.pas','ScrollBoundsProbe.dpr'):
        rel='decomp/recovered/'+UNIT+'/'+filename
        require((allow_changes and filename=='ScrollBounds.pas') or sha((project/UNIT/filename).read_bytes())==frozen[rel],
                'Scroll data source changed: pass --allow-changes')
    manifest=json.loads((project/'project.json').read_bytes())
    compiled=prior.compile_pascal(project,settings(manifest))
    entries=map_entries((project/UNIT/'build/ScrollBoundsProbe.map').read_text(),compiled)
    rows=[r for r in entries if r['symbol'].lower()=='scrollbounds.scrollcomparisonzero']
    require(len(rows)==1 and rows[0]['segment']==2,'Expected one typed Single DATA symbol')
    at=rows[0]['address']
    offset=prior.data_section(compiled,at,4)
    require(not any(at<r['address']<at+4 for r in entries),'Overlapping compiler data symbol')
    payload=compiled.__data__[offset:offset+4]
    require(payload==bytes(4),'Scroll comparison zero must remain positive Single zero')
    return payload,dict(symbol='ScrollBounds.ScrollComparisonZero',va=VA,file_offset=OFFSET,size=4,
        compiled_va=at,emitted_bytes=payload.hex(),source_coverage_credit=0,
        compiler_sha256=settings(manifest)['compiler_sha256'],
        source_sha256=sha((project/UNIT/'ScrollBounds.pas').read_bytes()))


def build(project,stage,allow_changes=False,workers=4):
    project,stage=project.resolve(),stage.resolve()
    data,manifest=masked_input(project)
    prior.clone(project,stage)
    payload,emitted=compile_zero(stage,allow_changes)
    # Discard BOTH original payloads before invoking the old source-data path.
    # The reviewed zero initializer restores the original readonly-literal value;
    # old EPSILON2's unchanged masked-input contract then remains fully applicable.
    data[OFFSET:OFFSET+4]=payload
    (stage/'opaque.bin').write_bytes(data)
    epsilon=prior.materialize(stage,allow_changes)
    # The four bytes are generated before ASM's opaque directive reads the stage.
    # No post-build patch and no new function/source credit are involved.
    report=prior.backend.build_project(stage,prior.backend.nasm_path(stage/'tools/nasm.exe'),
                                      allow_changes=allow_changes,workers=workers)
    report['source_data']=[epsilon,emitted]
    write_json(stage/'build/source-scroll-data.json',emitted)
    write_json(stage/'build/report.json',report)
    return report


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project',type=Path,default=ROOT/'decomp/recovered')
    parser.add_argument('--stage',type=Path,required=True,help='New short owned directory outside --project')
    parser.add_argument('--allow-changes',action='store_true')
    args=parser.parse_args()
    report=build(args.project,args.stage,args.allow_changes)
    print(json.dumps(dict(executable=str(args.stage.resolve()/'build/cossacks.exe'),
                          exact=report['whole_file_byte_exact'],sha256=report['sha256'])))


if __name__=='__main__':main()
