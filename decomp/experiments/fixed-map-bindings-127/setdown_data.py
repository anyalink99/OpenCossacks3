"""Install the two signed Integers emitted next to the compiled VCL SetDown setter."""
import re

import pefile
from address_link import image_bytes
from fixed_image import digest, inside, pascal_sets
from library_batch import map_entries
from source_data import data_section, require


MODULE = 'vcl-setdown-20261118'
SYMBOL = 'ComCtrls.DownMessage'
SETTER = 'ComCtrls.TToolButton.SetDown'
VA = 0x008F39F0
OFFSET = 5188592
SIZE = 8
OPAQUE = '9d35ba263c856841504f3e344f0c0858d70626c8786f23de36de341da8e9f1fa'
MASKED = 'cd9ed47736a0e7a9cecbd05fbd304ec21a19f94b1a95af3ba943d368b1203f48'


def owner(manifest):
    matches = [s for s in pascal_sets(manifest) if s.get('module')==MODULE]
    require(len(matches)<=1,'Duplicate DownMessage owner')
    return matches[0] if matches else None


def load_template(project,manifest):
    raw = inside(project,'opaque.bin').read_bytes()
    require(len(raw)==manifest['original_size'],'Opaque material was truncated')
    if owner(manifest) is None:
        require(digest(raw)==manifest['opaque_sha256'],'Opaque material was changed')
        return raw
    # Discard the whole interval BEFORE any integrity comparison. Keep the archive
    # template immutable and authenticate every byte outside the owned interval.
    masked = bytearray(raw)
    masked[OFFSET:OFFSET+SIZE] = bytes(SIZE)
    require(manifest['opaque_sha256']==OPAQUE and digest(masked)==MASKED,
            'Opaque input outside DownMessage or template identity changed')
    with pefile.PE(data=bytes(masked),fast_load=True) as pe:
        require(data_section(pe,VA,SIZE)==OFFSET,'DownMessage VA/file offset mismatch')
    for rows in (manifest['chunks'],*(s['functions'] for s in pascal_sets(manifest))):
        for row in rows:
            start = row['file_offset']
            require(not (start < OFFSET+SIZE and OFFSET < start+row['size']),
                    'DownMessage overlaps a generated interval')
    return masked


def emission(project,layer,compiled,allow_changes):
    require(layer['source_directory']=='pascal-vcl-142' and layer['entry_point']=='VCLProbe142.dpr'
            and layer['output_image']=='VCLProbe142.dll','Unexpected SetDown carrier')
    setter, = layer['functions']
    require(setter['map_symbol']==SETTER and setter['va']==0x45A5E8 and setter['size']==94,
            'Unexpected SetDown owner or extent')
    directory = inside(project,layer['source_directory'])
    source = (directory/'ComCtrls.pas').read_bytes()
    # Scope the type and Boolean index to the actual setter in this unit. Object
    # data and both addresses come from the current compiler and linker outputs.
    text = source.decode('latin1')
    body, = re.findall(r'(?ms)^procedure TToolButton\.SetDown\(Value: Boolean\);(.*?)^end;',text)
    require(re.match(r'\s*const\s+DownMessage:\s*array\[Boolean\] of Integer\s*=\s*\(',body)
            and 'FToolBar.Perform(DownMessage[Style = tbsCheck], Index,' in body,
            'DownMessage type or consuming expression changed')
    entries = map_entries((directory/'build/VCLProbe142.map').read_text(),compiled)
    addr, = {r['address'] for r in entries if r['segment']==2 and r['symbol']==SYMBOL}
    at, = {r['address'] for r in entries if r['segment']==1 and r['symbol']==SETTER}
    proof = setter['link_proof']
    field, = [p for p in proof['patches'] if p['offset']==68]
    require((at,addr,VA,'image_memory','typed_symbol_span_8',4)==(
        proof['compiled_va'],field['compiled_target'],field['native_target'],
        field['kind'],field['evidence'],field['width']),'DownMessage MAP/operand binding changed')
    # sete al / and eax,7f / mov edx,[eax*4+disp32]. The full body replay also
    # checks instruction boundaries, branch reachability and relocation fields.
    require(image_bytes(compiled,at+59,13)==bytes.fromhex('0f94c083e07f8b1485')+addr.to_bytes(4,'little'),
            'DownMessage indexed read changed')
    offset = data_section(compiled,addr,SIZE)
    require(not any(addr<=r['address']<addr+SIZE and r['symbol']!=SYMBOL for r in entries),
            'Another symbol overlaps DownMessage')
    payload = bytes(compiled.__data__[offset:offset+SIZE])
    require(len(payload)==SIZE,'Truncated DownMessage')
    require(allow_changes or payload==bytes.fromhex('0304000002040000'),'DownMessage baseline differs')
    return payload,dict(symbol=SYMBOL,va=VA,file_offset=OFFSET,size=SIZE,compiled_va=addr,
                        compiled_setter=at,emitted_bytes=payload.hex(),source_sha256=digest(source),
                        source_coverage_credit=0)
