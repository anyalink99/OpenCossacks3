"""Verify the source selectors, class-owned override strings and literal storage."""
import argparse
import sys
import struct
from functools import lru_cache
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent/'cadencer-subscriber-properties-20261121'))
from pascal_batch import ROOT, PROJECT, base, recipe, verify, read, digest, image_bytes, decode
from recovery_scan_inputs import names_and_bounds
from runtime_slots import call
from defaults import native_text, constants

SLUG = 'pascal-hdr-shader-sources'
SOURCE = SLUG + '/HDRShaderSources.pas'
META = ROOT / 'decomp/reference/delphi_metadata.json'

@lru_cache(maxsize=1)
def owner():
    meta = read(META)
    assert meta['input_sha256'] == base.BASELINE
    cl, = [cl for cl in meta['classes'] if cl['name'] == 'TXPHDRToneMapShader']
    return cl

known_rtl = {}
def bindings(case, ca, c, va, n, entries, layer):
    cl = owner()
    off = case['offset']
    assert cl['size'] == 604 and cl['unit'].lower() == 'xphdrtonemapshader'
    assert [f['type'] for f in cl['managed_fields'] if f['offset'] == off] == ['String']
    assert names_and_bounds()[0][case['id']] == {va}
    site = case['site']
    assert case['caller'] < site < names_and_bounds()[1][case['caller']]
    assert call(n,site) == va and image_bytes(n, site-5,5) in (bytes.fromhex('8d55fc8bc3'),bytes.fromhex('8d55f88bc3'))
    raw = native_text(PROJECT / SLUG / case['file'])
    assert len(raw)==case['length'] and digest(raw)==case['sha256'] and b'void main' in raw
    assert case['ptr'] == va+60
    if not known_rtl:
        known_rtl.update(base.engine.unique_bindings(entries,names_and_bounds()[0]))
    known = dict(known_rtl)
    def literal(pe, at):
        rows = list(decode(image_bytes(pe,at,52),at))
        imm, = [ins for ins in rows if ins.mnemonic=='mov' and ins.op_str.startswith('edx, 0x')]
        address = imm.operands[1].imm
        assert image_bytes(pe,address-8,len(raw)+9)==struct.pack('<iI',-1,len(raw))+raw+b'\0'
        return address
    ptr = literal(c,ca)
    assert literal(n,va)==case['ptr']
    known[ptr] = case['ptr']
    for at in (12,29,44):
        assert known.get(call(c,ca+at))==call(n,va+at),(case['method'],at,known.get(call(c,ca+at)),call(n,va+at))
    return (), (), known, dict(owner=cl['name'],type='AnsiString',field_offset=off,instance_size=cl['size'],
        caller=case['caller'],call_site=site,literal_pointer=case['ptr'],compiled_pointer=ptr,
        shader=case['file'],shader_sha256=case['sha256'],text_size=len(raw))

def run(install):
    p=read(PROJECT/'project.json')
    seed,=[l for l in p['pascal_layers'] if l.get('module')=='remainder-seven-20261121']
    unit='HDRShaderSources'; dpr='HDRSourceProbe.dpr'
    cases=read(HERE/'cases.json')
    generated=PROJECT/SLUG/'HDRShaderDefaults.pas'
    assert generated.read_bytes().replace(b'\r\n', b'\n')==constants(PROJECT/SLUG,cases)
    layer=recipe(seed,SLUG,dpr,[SOURCE,SLUG+'/HDRShaderDefaults.pas',SLUG+'/'+dpr])
    inputs=[META,HERE/'defaults.py',*(PROJECT/SLUG/path for path in sorted({c['file'] for c in cases}))]
    verify(HERE,layer,unit,SOURCE,cases,bindings,install,inputs)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--install',action='store_true');run(p.parse_args().install)
