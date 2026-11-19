"""Bind TNT menu sizing and drawing to their virtual methods and typed flags."""
from pathlib import Path
import re
import struct

from capstone.x86_const import X86_OP_MEM
from address_link import relocation_types
from call_bindings import import_thunks
from trial import read, require, v


HERE = Path(__file__).resolve().parent
BASE = HERE.parent
FILE_PATH = BASE/'tnt-file-primitives-20261119/file_primitives.py'
FILE = v.load('_tnt_menu_platform_pointer',FILE_PATH)
REG = FILE.REG
SOURCE = v.D/'recovered/pascal-fast-tnt-112/TntMenus.pas'
WINDOWS = v.D/'reference/delphi7/Source/Rtl/Win/Windows.pas'
GRAPHICS = v.D/'reference/delphi7/Source/Vcl/Graphics.pas'
RETAINED = BASE/'unicode-ui-20261116b/proof.json'
TEXT_WIDTH = BASE/'fast-tnt-122/proof.json'
INPUTS = (Path(__file__).resolve(),FILE_PATH,SOURCE,WINDOWS,GRAPHICS,RETAINED,TEXT_WIDTH,*FILE.INPUTS)
KERNEL = 0x404D1C
LAYOUT = {
    0x8E1E24: (b'\xc2\x08\x00', ((0x21,0x1AA,0x1AE,0x1BB,0x1C2), (0xB7,0x128,0x12C,0x17F,0x186),
                                  (0xCF,0xF2,0xF6,0x105,0x10C), (0x13E,0x164,0x168,0x177,0x17E))),
    0x8E224C: (b'\xc2\x04\x00', ((0x25,0x190,0x194,0x1AE,0x1B5),(0x75,0x13C,0x140,0x15A,0x161))),
}


def dispatch(compiled,native,mapped):
    cv,nv = v.s.class_identity(compiled,native,'TTntMenuItem')
    for name,slot,va in (('AdvancedDrawItem',48,0x8E1E24),('MeasureItem',56,0x8E224C),
                         ('GetActionLinkClass',104,0x8E2408)):
        ca, = mapped[1,('TntMenus.TTntMenuItem.'+name).casefold()]
        require(all(relocation_types(pe).get(vm+slot)==3 and v.s.ptr(pe,vm+slot)==at
                    for pe,vm,at in ((compiled,cv,ca),(native,nv,va))), 'TNT menu virtual method differs: '+name)
        yield ca,va,dict(kind='Same TTntMenuItem virtual method owner',method=name,slot=slot)

    for name,va in (('TPopupMenu',0x4805E4),('TTntMenuActionLink',0x8D7FF8)):
        cv,nv = v.s.class_identity(compiled,native,name)
        witness = v.scene.class_cell(compiled,cv-76,native,nv-76)
        require(witness and nv-76==va and witness['native_class']['name']==name,'Menu VMT differs: '+name)
        yield cv-76,nv-76,witness


def child_calls(compiled,native,mapped):
    for parent,n_parent,size,offset,name,va in (
        ('TTntMenuItem.AdvancedDrawItem',0x8E1E24,459,0x19F,'DrawMenuText',0x8E1A5C),
        ('TTntMenuItem.MeasureItem',0x8E224C,444,0xB6,'TTntMenuItem.MeasureItemTextWidth',0x8E21F8),
        ('DrawMenuText',0x8E1A5C,963,0xB9,'MenuItemHasBitmap',0x8E14B8),
        ('DrawMenuText',0x8E1A5C,963,0x23F,'TTntMenuItem.GetAlignmentDrawStyle',0x8E1A24),
    ):
        c_parent, = mapped[1,('TntMenus.'+parent).casefold()]
        ca, = mapped[1,('TntMenus.'+name).casefold()]
        for pe,at,target in ((compiled,c_parent,ca),(native,n_parent,va)):
            code = v.image_bytes(pe,at,size)
            call, = (i for i in v.decode(code,at) if i.address==at+offset)
            require(call.mnemonic=='call' and call.operands[0].imm==target,'Menu child call differs: '+name)
        yield ca,va,dict(kind='Validated source call in menu draw or measure owner',parent=parent,operand=offset+1)


def platform(compiled,native,mapped,idr):
    yield next(FILE.scalar_bindings(compiled,native,mapped))
    c_init, = mapped[1,'sysutils.initplatformid']
    n_init, = idr['sysutils.initplatformid']
    for name,field,offset,cc,nc in (
        ('Win32MajorVersion',4,37,0x4882A0,0x8FC000),
        ('Win32MinorVersion',8,46,0x488490,0x8FC83C),
        ('Win32Platform',16,28,0x4885C8,0x8FCDB8),
    ):
        owner, = mapped[2,'sysutils.'+name.casefold()]
        roles = []
        for pe,at,cell in ((compiled,c_init,cc),(native,n_init,nc)):
            code = v.image_bytes(pe,at,50)
            require(code[:15]==bytes.fromhex('81c46cffffffc704249400000054e8')
                    and code[19:23]==bytes.fromhex('85c07450')
                    and code[offset-5:offset]==bytes((0x8B,0x44,0x24,field,0xA3))
                    and import_thunks(pe)(REG.direct_call(pe,at+14))==(b'kernel32.dll',b'GetVersionExA'),
                    'Win32 version assignment differs')
            relocs = relocation_types(pe)
            state = v.s.ptr(pe,at+offset)
            require(relocs.get(at+offset)==relocs.get(cell)==3 and v.s.ptr(pe,cell)==state,
                    'Version state import differs')
            roles.append(state)
        require(roles[0]==owner,'Win32 version field lacks Delphi MAP owner')
        yield cc,nc,dict(kind='GetVersionExA result field and relocated input',symbol=name,offset=field)

    report, = (row for row in read(FILE.VERSION)['bindings'].values()
               if isinstance(row,dict) and row.get('symbol')=='TntSysUtils.Win32PlatformIsXP')
    owner, = mapped[2,'tntsysutils.win32platformisxp']
    for pe,cell,storage in ((compiled,0x4883D0,owner),(native,0x8FC4E8,0x905F75)):
        require(relocation_types(pe).get(cell)==3 and v.s.ptr(pe,cell)==storage,'XP compatibility flag differs')
    require(report['native_cells']==[0x8FC4E8],'Prior XP initialization witness differs')
    yield 0x4883D0,0x8FC4E8,dict(kind='Verified TNT Win32PlatformIsXP import',evidence=report)


def tables(compiled,native,mapped):
    source = SOURCE.read_text(encoding='latin1')
    windows = WINDOWS.read_text(encoding='latin1')
    declaration, = re.findall(r'Alignments:\s*array\[TPopupAlignment\]\s*of Word\s*=\s*\(([^)]+)\)',source)
    masks = []
    for token in (name.strip() for name in declaration.split(',')):
        value, = re.findall(r'^\s*'+token+r'\s*=\s*(\$?[0-9A-Fa-f]+);',windows,re.M)
        masks.append(int(value[1:],16) if value.startswith('$') else int(value))
    raw = struct.pack('<3H',*masks)
    align, = mapped[2,'tntmenus.alignments']
    require(v.image_bytes(compiled,align,6)==v.image_bytes(native,0x8FB950,6)==raw,
            'TPopupAlignment draw table differs')
    yield align,0x8FB950,dict(kind='Complete TPopupAlignment Word array',masks=masks)

    font = GRAPHICS.read_text(encoding='latin1')
    require('Font.Style := [fsBold];' in source and re.search(r'TFontStyle\s*=\s*\(fsBold\s*,',font),
            'Menu default item bold font set differs')
    require(v.image_bytes(compiled,0x4800DC,4)==v.image_bytes(native,0x8E1E20,4)==b'\x01\0\0\0',
            'Menu bold font set or pool extent differs')
    yield 0x4800DC,0x8E1E20,dict(kind='Complete emitted [fsBold] set',mask=1)


def retained(compiled,native,mapped):
    for path,va,name in ((RETAINED,0x8E1FF0,'TntMenus.TTntMenuItem.DoDrawText'),
                         (RETAINED,0x8E0DC4,'TntMenus.WideShortCutToText'),
                         (TEXT_WIDTH,0x8D409C,'TntGraphics.WideCanvasTextWidth')):
        row, = (r for r in read(path)['functions'] if r['va']==va)
        ca, = mapped[1,name.casefold()]
        raw = v.image_bytes(native,va,row['size'])
        require(row.get('map_symbol',row.get('symbol')).casefold()==name.casefold()
                and row['status']=='full_pascal_exact' and row['native_sha256']==v.sha(raw),
                'Previously accepted TNT rendering helper differs')
        yield ca,va,dict(kind='Pinned accepted Unicode rendering helper',symbol=name,
                         size=len(raw),native_sha256=v.sha(raw))


def cleanup_graph(pe,at,size,shapes,handler,terminal):
    code,fields = REG.code_fields(pe,at,size)
    relocs=relocation_types(pe)
    fs=set()
    frames=[]
    for register,unlink,resume,target,continuation in shapes:
        require(code[register-4:register]==bytes.fromhex('33c05568')
                and code[register+4:register+10]==bytes.fromhex('64ff30648920')
                and code[unlink-5:unlink+4]==bytes.fromhex('33c05a595964891068')
                and relocs.get(at+register)==relocs.get(at+resume)==3,
                'TNT menu FS registration or unlink differs')
        require(fields[register].target==at+target and fields[resume].target==at+continuation
                and code[target-1:target+1]==b'\xc3\xe9' and code[target+5]==0xEB
                and fields[target+1].target==handler and fields[target+6].target==at+resume+4
                and continuation==target+7,'TNT menu handler, cleanup or continuation differs')
        fs.update((register+4,register+7,unlink))
        frames.append(dict(registration=at+register-4,unlink=at+unlink,
                           cleanup=at+resume+4,handler=at+target,continuation=at+continuation))
    decoded=v.decode(code,at)
    rect_copy = set(range(0x13,0x17)) if size==459 else set()
    if rect_copy:
        require(code[0x13:0x17]==b'\xa5'*4,'TRect value requires all four implicit ES stores')
    require({i.address-at for i in decoded if any(o.type==X86_OP_MEM and o.mem.segment for o in i.operands)}==fs|rect_copy
            and bytes(decoded[-1].bytes)==terminal,'Unverified menu segment access or stack exit')
    return code,dict(end=at+size,frames=frames,instruction_sizes=[i.size for i in decoded],
                     rect_copy_offsets=sorted(rect_copy))


def prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs):
    va,size=item['va'],item['size']
    if va not in LAYOUT:
        return REG.prove_owner(item,compiled,native,ca,bounds,mapped,index,pairs)
    chunks=index['ranges'].get(str(va),{}).get('chunks',[])
    require(chunks==item['native_chunks'] and ca+size<=bounds[ca]['upper_bound']
            and va+size==item['native_bound']
            and not any(c['start']<va+size and va<c['end'] for k,r in index['ranges'].items() if int(k)!=va
                        for c in r['chunks']),'Menu method extent crosses a distinct owner')
    handler,=mapped[1,'system.@handlefinally']
    terminal,shapes=LAYOUT[va]
    code,graph=cleanup_graph(compiled,ca,size,shapes,handler,terminal)
    raw,native_graph=cleanup_graph(native,va,size,shapes,KERNEL,terminal)
    patches=v.prove_body(code,ca,compiled,raw,va,native,pairs,finally_handlers=(KERNEL,))
    indexed=sum(c['end']-c['start'] for c in chunks)
    symbol=item['symbol']
    row=dict(symbol=symbol,map_symbol=symbol,name=symbol.partition('.')[2],va=va,compiled_va=ca,size=size,
             indexed_bytes=indexed,outside_index_bytes=size-indexed,native_chunks=chunks,profile='ordinary',
             status='full_pascal_exact',code=code.hex(),native=raw.hex(),compiled_sha256=v.sha(code),
             native_sha256=v.sha(raw),patches=patches,graph=graph,native_graph=native_graph,
             compiled_finally_handlers=[handler],instruction_sizes=graph['instruction_sizes'])
    require(v.replay_link(code,ca,compiled,va,v.proof(row))==raw,'Menu rendering replay differs')
    return row


def bindings(compiled,native,mapped,idr,map_text,pairs,index):
    yield from dispatch(compiled,native,mapped)
    yield from child_calls(compiled,native,mapped)
    yield from platform(compiled,native,mapped,idr)
    yield from tables(compiled,native,mapped)
    yield from retained(compiled,native,mapped)
