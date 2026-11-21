"""Check Win32 window-creation declarations, retained FPU ABI and typed owners."""
import json
import re

from runtime_slots import call, slot

APP=0x47B500
CREATE=0x4090CC
WIDE=0x409074


def native_narrow_owner(v, h, n, index):
    # Read-only reference from the native application constructor. Its body is
    # outside this batch and receives no ownership claim or source credit.
    h.require(index['ranges'][str(CREATE)]['chunks']==[dict(start=CREATE,end=CREATE+85)],
              'Different fixed indexed narrow wrapper extent')
    imports=h.import_thunks(n)
    h.require(imports(call(n,APP+95))==(b'user32.dll',b'GetClassInfoA')
              and imports(call(n,APP+119))==(b'user32.dll',b'RegisterClassA')
              and call(n,APP+239)==CREATE,'Different native application window setup call')
    table=slot(n,APP+115)
    cls=slot(n,APP+235)
    h.require(cls==table+36 and v.image_bytes(n,slot(n,cls),13)==bytes.fromhex('544170706c69636174696f6e00'),
              'Different native application window class operand')
    return dict(kind='fixed_narrow_wrapper_and_native_application_call',
                native_parent=APP,operand=240,window_class='TApplication',indexed_extent=85)


def wrapper_contract(v, h, c, n, entries, mapped, idr, accepted, rows, source, narrow_owner):
    require=h.require
    delta=v.load('_pinned_stock_win32_FPU_ABI',v.D/'experiments/win32-geometry-and-query-20261118/verify.py')
    names={(q['symbol'],q['segment']):q['address'] for q in entries
           if mapped[q['segment'],q['symbol'].casefold()]=={q['address']}}
    rtl=(v.D/'reference/delphi7/Source/Rtl/Sys/System.pas').read_text(encoding='latin1')
    fpu,_=delta.fpu_contract(n,c,source['map'],names,idr,rtl)
    pairs={(a,b):dict(kind='pinned_Delphi_x87_control_word_ABI',symbol=s,contract=p)
           for s,(a,b,p) in fpu.items()}
    proof=v.D/'experiments/tnt-unicode-window-20261119/proof.json'
    artifact=json.loads(proof.read_bytes())
    parent,=[r for r in artifact['functions'] if r['va']==0x8E3A88]
    assert accepted[parent['va']]['ranges']==[[parent['va'],parent['va']+parent['size']]]
    assert v.sha(v.image_bytes(n,parent['va'],parent['size']))==parent['native_sha256']
    fact,=[r for r in parent['patches'] if r['offset']==324 and r['native_target']==WIDE]
    require(fact['kind']=='relative_branch' and fact['evidence']=='pinned_symbol_binding'
            and call(n,parent['va']+323)==WIDE,'Different retained TNT Unicode call site')
    owners={WIDE:dict(kind='exact_retained_TntWinControl_unicode_window_call',parent=parent['va'],
                      operand=324,native_sha256=parent['native_sha256'],
                      proof=proof.relative_to(v.D.parent).as_posix()),
            CREATE:narrow_owner}
    wrapper_roles={WIDE:('createwindowexw','PWideChar','CreateWindowExW',36,63),
                   CREATE:('createwindow','PChar','CreateWindowExA',32,61)}
    imports=h.import_thunks(c),h.import_thunks(n)
    for row in rows:
        va=row['va'];name,caption,api,pop,off=wrapper_roles[va]
        label='windows.'+name
        ca=row['compiled_va']
        declarations=re.findall(r'(?ims)^function\s+'+name+r'\s*\((.*?)\)\s*:\s*HWND\s*;\s*(stdcall)?',
                                source['windows'])
        require(len(declarations)==2 and all('lpWindowName: '+caption in s and 'lpClassName: '+caption in s
                                             and not abi for s,abi in declarations),
                'Different exact Windows register Pascal signature for '+label)
        target='_CreateWindowExW' if va==WIDE else '_CreateWindowEx'
        require(re.search(r'(?is)function\s+'+target+r'\s*\([^)]*\)\s*:\s*HWND\s*;\s*stdcall;'
                          r"\s*external user32 name '"+api+r"';",source['windows']),
                'Different external stdcall Windows declaration')
        for image,start,getimport in ((c,ca,imports[0]), (n,va,imports[1])):
            require(v.image_bytes(image,start+row['size']-3,3)==bytes((0xC2,pop,0))
                    and getimport(call(image,start+off))==(b'user32.dll',api.encode('ascii')),
                    'Different register return size or ANSI/Unicode stdcall import role')
        a,b=call(c,ca+off),call(n,va+off)
        pairs[a,b]=dict(kind='same_import_thunk',library='user32.dll',symbol=api)
    return pairs,owners
