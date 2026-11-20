"""Distinguish the editable Pascal parent from its retained nested callback helper."""
from pathlib import Path
import re

from trial import require, v

INPUTS = (Path(__file__).resolve(), Path(v.scene.__file__),
          v.D/'recovered/pascal-fast-vcl-129/Menus.pas')
ITERATE = (0x4465C0, 0x480E20)
PARENTS = (0x446620, 0x480E80)
SIZE = 96


def direct_source(archive, item, map_text, compiled, address):
    path = archive/item['source_path']
    text = path.read_text(encoding='latin1')
    parent, = re.finditer(
        r'(?ms)^'+re.escape(item['declaration'])+r'\n.*?^begin\n.*?^end;', text,
    )
    child, = re.finditer(
        r'(?ms)^  function Iterate\(var I: Integer; MenuItem: TMenuItem; AFunc: Pointer\): Boolean;'
        r'\n.*?^  end;', parent.group(),
    )
    parent_start = text.count('\n', 0, parent.start())+1
    parent_end = text.count('\n', 0, parent.end())+1
    child_first = parent_start + parent.group().count('\n',0,child.start())
    child_last = parent_start + parent.group().count('\n',0,child.end())
    outer = parent.group()[:child.start()] + parent.group()[child.end():]
    require(not re.search(r'\b(?:asm|assembler|external|forward)\b',outer,re.I)
            and outer.count('Done := Iterate(')==2
            and 'PUSH    DWORD PTR [EDX]' in child.group()
            and 'CALL    DWORD PTR AFunc' in child.group()
            and 'ADD     ESP,4' in child.group(),
            'Different Pascal lexical parent or retained static-link source')
    lines = v.scene.line_table(map_text,compiled,'Menus')
    parent_lines = [line for at,line in lines if address <= at < address+item['size']]
    child_lines = [line for at,line in lines if ITERATE[0] <= at < ITERATE[0]+SIZE]
    require(parent_lines and child_lines
            and all(parent_start <= line <= parent_end and not child_first <= line <= child_last
                    for line in parent_lines)
            and all(child_first <= line <= child_last for line in child_lines),
            'Detailed MAP does not separate the parent from the lexical helper')
    return dict(file=path.name, first_line=parent_start, end_line=parent_end,
                declaration=item['declaration'], retained_child_lines=[child_first,child_last],
                map_source_lines=sorted(set(parent_lines)))


def retained_iterate(compiled, native, mapped, idr):
    images = compiled,native
    require(mapped[1,'menus.iterate']=={ITERATE[0]} and idr['menus.iterate']=={ITERATE[1]},
            'Different named lexical helper')
    pairs = {}
    for symbol, (ca, va) in (
        ('Menus.TMenuItem.GetCount',(0x448B60,0x483400)),
        ('Menus.TMenuItem.GetItem',(0x448B70,0x483410)),
    ):
        require(mapped[1,symbol.casefold()]=={ca} and idr[symbol.casefold()]=={va},
                'Different helper menu item accessor')
        pairs[ca] = va
    for pe, parent, target in zip(images, PARENTS, ITERATE):
        for start, site in ((0x80,0x89),(0x9A,0xA4)):
            branch = v.image_bytes(pe,parent+site,6)
            require(v.image_bytes(pe,parent+start,1)==b'\x55'
                    and branch[0]==0xE8 and branch[5]==0x59
                    and parent+site+5+int.from_bytes(branch[1:5],'little',signed=True)==target,
                    'Different static-link setup or caller stack cleanup')
        require(v.image_bytes(pe,target+0x36,11)==bytes.fromhex('8b5508ff32ff55f883c404'),
                'Different lexical callback mechanism or stack cleanup')
    left, right = (v.image_bytes(pe,at,SIZE) for pe,at in zip(images,ITERATE))
    patches = v.prove_body(left,ITERATE[0],compiled,right,ITERATE[1],native,pairs)
    return *ITERATE, dict(kind='Retained lexical helper with fully matched callback frame and assembly',
                          source_credit=0, bytes=SIZE, compiled_sha256=v.sha(left),
                          native_sha256=v.sha(right), patches=patches)
