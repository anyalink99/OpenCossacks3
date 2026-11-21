"""Establish SearchReplace from typed native dialog calls and its lexical helper."""
from address_link import image_bytes, relocation_types
from runtime_slots import call


def recover(v, helper, c, n, mapped, idr, rows, source):
    require=helper.require
    search, bounds=(rows[va] for va in (0x8B8A6C,0x8B89E4))
    ca,va=search['compiled_va'],search['va']
    child_c,child_n=bounds['compiled_va'],bounds['va']
    require(idr['synedit.sub_008b8a6c']=={va} and idr['synedit.sub_008b89e4']=={child_n}
            and bounds['source']['parent']==search['source']['declaration']
            and call(c,ca+710)==child_c and call(n,va+710)==child_n
            and bounds['code']==bounds['raw'] and len(bounds['raw'])==135,
            'Different independently bounded lexical search range helper')
    require('function InValidSearchRange(First, Last: integer): boolean;' in source and
            "Raise ESynEditError.Create('No search engine has been assigned');" in source,
            'Different SynEdit search signature and receiver guard')
    node=v.s.class_identity(c,n,'TCustomSynEdit')
    for pe,root,meta in zip((c,n),(ca,va),node):
        size=int.from_bytes(image_bytes(pe,meta-40,4),'little')
        require(size>0x32b and image_bytes(pe,root+49,10)==bytes.fromhex('8b45fc83b82803000000'),
                'Different search engine field at offset 0x328')
    callers=(
        ('frmaixeditor.taixeditor.finddialogfind',0x8C622C,106,100,'8b400833c95a'),
        ('frmaixeditor.taixeditor.replacedialogreplace',0x8C74F8,313,308,'8b40085a59'),
    )
    sites=[]
    for method,parent,offset,load,body in callers:
        expected=bytes.fromhex(body)
        require(idr[method]=={parent} and image_bytes(n,parent+load,len(expected))==expected
                and call(n,parent+offset)==va, 'Different native find/replace caller and register arguments')
        sites.append(dict(symbol=method,call_at=parent+offset,receiver_field=8,registers=['eax','edx','ecx']))
    owner=dict(kind='typed_SynEdit_native_Find_and_Replace_callers',callers=sites,vmt=node,
               field=0x328,declaration=search['source']['declaration'],stack_argument='TSynSearchOptions')
    child=dict(kind='exact_nested_search_range_extent',parent_ownership=owner,operand=711,
               declarations=[search['source'],bounds['source']],size=135,native_sha256=v.sha(bounds['raw']))
    return {va:owner,child_n:child},{(child_c,child_n):child}
