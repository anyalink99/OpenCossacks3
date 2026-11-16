"""Full typed, named Graphics initial data; native storage remains retained."""
import re
from address_link import image_bytes,relocation_types,sha

def pin(c,n,names,source,terms):
 assert re.search(r'DefFontData:\s*TFontData\s*=\s*\(\s*Handle: 0;\s*Height: 0;\s*Pitch: fpDefault;\s*Style: \[\];\s*Charset\s*: DEFAULT_CHARSET;\s*Name: \'MS Sans Serif\'\);',source)
 assert re.search(r'TFontData\s*=\s*record\s+Handle: HFont;\s+Height: Integer;\s+Pitch: TFontPitch;\s+Style: TFontStylesBase;\s+Charset: TFontCharset;\s+Name: TFontDataName;\s+end;',source)
 assert re.search(r'PenStyles:\s*array\[TPenStyle\] of Word\s*=\s*\(PS_SOLID, PS_DASH, PS_DOT, PS_DASHDOT, PS_DASHDOTDOT, PS_NULL,\s*PS_INSIDEFRAME\);',source)
 # Both actual compiler and native initialization call SizeOf(TFontData)=44.
 witness=[t for t in terms if t.get('symbol')=='Graphics.FontManager'and t.get('anchor',{}).get('resource_data_size')==44]
 assert len(witness)==1
 specs=[('Graphics.DefFontData',(bytes(10)+b'\x01\x0dMS Sans Serif').ljust(44,b'\0'),'TFontData'),('Graphics.PenStyles',b''.join(x.to_bytes(2,'little')for x in range(7)),'array[TPenStyle] of Word')]
 assert re.search(r'PenModes:\s*array\[TPenMode\] of Word\s*=',source)
 specs.append(('Graphics.PenModes',b''.join(x.to_bytes(2,'little')for x in [1,16,11,6,13,4,14,5,12,3,15,2,9,8,7,10]),'array[TPenMode] of Word'))
 spans=[];report=[]
 for symbol,expected,typ in specs:
  ca=names[symbol];size=len(expected);assert image_bytes(c,ca,size)==expected
  matches=[]
  for section in n.sections:
   data=section.get_data();off=data.find(expected)
   while off>=0:
    matches.append(n.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+off);off=data.find(expected,off+1)
  assert len(matches)==1,(symbol,matches);na=matches[0]
  for pe,at in[(c,ca),(n,na)]:
   sec=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
   assert not sec.Characteristics&0x20000000
   assert at+size<=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+sec.Misc_VirtualSize
   assert not any(at<=r<at+size for r in relocation_types(pe))
   assert image_bytes(pe,at,size)==expected
  spans.append(dict(rebuilt=ca,native=na,size=size))
  report.append(dict(kind='unique_complete_named_typed_initial_data',symbol=symbol,type=typ,compiled_va=ca,native_va=na,size=size,initial_bytes=expected.hex(),initial_sha256=sha(expected),native_unique_occurrences=1,native_storage_retained=True,source_data_installed=False,source_credit=0))
 return spans,report
