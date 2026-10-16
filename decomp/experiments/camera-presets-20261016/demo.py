"""Build one explicitly edited Pascal setter; never install fixture callees."""
import argparse
import json
from pathlib import Path
import struct
import sys

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from graph_link import bounded_body,code_symbols,relocate_body
from out_of_line import append_code_section,check_entry
from runtime_verify import verify_edited_image


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,default=OUT/'instant-demo')
    args=parser.parse_args()
    native,index,manifest,pins=p.inputs()
    directory=args.output.resolve()
    directory.mkdir(parents=True,exist_ok=False)
    source=(OUT/'CameraPresets.pas').read_text()
    old='begin GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Smoothing := Value; end;'
    new='begin GetCameraInfoManager(GetDMScriptRoot^.SubManager)^.Smoothing := False; end;'
    assert source.count(old)==1
    (directory/'CameraPresets.pas').write_text(source.replace(old,new))
    (directory/'Pilot.dpr').write_text('library Pilot; uses CameraPresets; exports SetCameraInfoSmoothingChange; begin end.\n')
    pe=compile_pascal(directory.parent,p.settings_for(manifest,directory.name))
    symbols=code_symbols((directory/'build/Pilot.map').read_text(),pe,'CameraPresets')
    names={s['name']:s for s in symbols.values()}
    symbol=names['SetCameraInfoSmoothingChange']
    code,fields=bounded_body(pe,symbol['va'],symbol['upper_bound'])
    assert code.endswith(b'\xc2\x04\x00'), 'stdcall Boolean stack ABI changed'
    bindings={names[n]['va']:v for n,v in [('GetDMScriptRoot',0x705944),('GetCameraInfoManager',0x710270)]}
    assert len(fields)==2 and {f.target for f in fields}==set(bindings)
    va,size=0x6005b8,29
    checks=check_entry(native,index,va,size)
    baseline=(ROOT/'game/cossacks.exe').read_bytes()
    _,section=append_code_section(baseline,code)
    relocated,patches=relocate_body({'va':symbol['va'],'code':code,'fields':fields},section['va'],bindings)
    image,section=append_code_section(baseline,relocated)
    thunk=b'\xe9'+struct.pack('<i',section['va']-va-5)+b'\x90'*(size-5)
    offset=native.get_offset_from_rva(va-native.OPTIONAL_HEADER.ImageBase)
    image[offset:offset+size]=thunk
    report={'status':'experimental_edited_image_built','baseline_sha256':p.sha(baseline),'sha256':p.sha(image),
            'pins':pins,'source_sha256':p.sha((directory/'CameraPresets.pas').read_bytes()),
            'compiler_image_sha256':p.sha((directory/'build/Pilot.dll').read_bytes()),
            'change':{'before':old,'after':new},'bindings':bindings,'patches':patches,'section':section,
            'placement':{'entry_va':va,'old_size':size,'placed_va':section['va'],'new_size':len(code),
                         'entry_thunk_hex':thunk.hex(),'entry_checks':checks},
            'claim':'Intentional force-instant setter edit, not original equivalence; only this compiled body is installed'}
    verify_edited_image(bytes(image),report,baseline)
    (directory/'cossacks.exe').write_bytes(image)
    (directory/'report.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({'status':report['status'],'body_bytes':len(code),'sha256':report['sha256']}))


if __name__=='__main__':main()
