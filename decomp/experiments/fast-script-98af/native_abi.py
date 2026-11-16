"""VARUTILS assign-procedure ABI witnesses for the Variants source view."""
import struct
from address_link import image_bytes, decode, prove_body, relocation_types, sha


def ptr(image, address):
    return struct.unpack("<I", image_bytes(image, address, 4))[0]


def import_identity(image, target, entries):
    code=image_bytes(image,target,6)
    assert code[:2]==b"\xff\x25" and relocation_types(image)[target+2]==3
    return entries[struct.unpack_from("<I",code,2)[0]]


def literal(image,address):
    text=image_bytes(image,address,64).split(b"\0",1)[0]
    return text.decode("ascii")


def ole_slots(compiled,native,compiled_names,compiled_imports,native_imports):
    ci,ni=compiled_names["VarUtils.InitializeVarUtils"],0x4188D4
    result=[]
    for pe,start,imports in ((compiled,ci,compiled_imports),(native,ni,native_imports)):
        head=image_bytes(pe,start,17)
        assert head[:5]==bytes.fromhex("558bec5168") and head[9]==0xE8
        assert literal(pe,struct.unpack_from("<I",head,5)[0])=="oleaut32.dll"
        dest=start+14+struct.unpack_from("<i",head,10)[0]
        assert import_identity(pe,dest,imports)==("kernel32.dll","GetModuleHandleA")
        assert head[14:]==bytes.fromhex("8945fc")
        rows=[]
        for i in range(22):
            at=start+17+22*i
            body=image_bytes(pe,at,22)
            assert body[:2]==b"\x55\xba" and body[6]==0xb8 and body[11]==0xe8
            assert body[16:18]==b"\x59\xa3"
            fallback,name,slot=(struct.unpack_from("<I",body,pos)[0] for pos in (2,7,18))
            resolver=at+16+struct.unpack_from("<i",body,12)[0]
            assert pe.get_section_by_rva(slot-pe.OPTIONAL_HEADER.ImageBase).Characteristics&0x80000000
            rows.append((literal(pe,name),slot,fallback,resolver))
        resolver_set={row[3] for row in rows}
        resolver,=resolver_set
        code=image_bytes(pe,resolver,43)
        entries=[ins.operands[0].imm for ins in decode(code,resolver) if ins.mnemonic=="call"]
        call,=entries
        assert import_identity(pe,call,imports)==("kernel32.dll","GetProcAddress")
        result.append((rows,code,resolver,call))

    (cs,cc,ca,cimp),(ns,nc,na,nimp)=result
    assert na==0x4188A8 and [r[0] for r in cs]==[r[0] for r in ns]
    prove_body(cc,ca,compiled,nc,na,native,{cimp:nimp})
    return {r[1]:(q[1],r[0]) for r,q in zip(cs,ns)}, dict(
        kind="original_VarUtils_oleaut32_assignments",compiled_initializer=ci,native_initializer=ni,
        compiled_resolver=ca,native_resolver=na,native_resolver_sha256=sha(nc),entries=[r[0] for r in ns])


def direct_call(pe, at):
    raw = image_bytes(pe, at, 5)
    assert raw[:1] == b"\xe8"
    return at + 5 + struct.unpack_from("<i", raw, 1)[0]


def runtime_storage(c, n, names, reverse, imports_c, imports_n):
    cinit, ninit = names["VariantView98af.VariantView98af"], 0x420A7C
    cfinal, nfinal = cinit - 120, 0x420A04
    result, evidence = {}, []
    for pe, init, final, imports in ((c,cinit,cfinal,imports_c),(n,ninit,nfinal,imports_n)):
        assert image_bytes(pe,final+0x1E,1)==image_bytes(pe,init+0x89,1)==b"\x68"
        assert ptr(pe,final+0x1F)==ptr(pe,init+0x8A)
        assert import_identity(pe,direct_call(pe,final+0x23),imports)==("kernel32.dll","DeleteCriticalSection")
        assert import_identity(pe,direct_call(pe,init+0x8E),imports)==("kernel32.dll","InitializeCriticalSection")
        assert image_bytes(pe,final+0x28,1)==image_bytes(pe,final+0x38,1)==b"\xb8"
    assert direct_call(c,cfinal+0x33)==names["System.@DynArrayClear"]
    assert direct_call(n,nfinal+0x33)==0x406E7C
    for name,offset in (("LVarTypeSync",0x1F),("LVarTypes",0x29),("CText",0x39),("NullAsStringValue",0x4E)):
        ca,na=ptr(c,cfinal+offset),ptr(n,nfinal+offset)
        assert reverse[ca]=="VariantView98af."+name
        result[ca]=na
        evidence.append(dict(kind="original_variant_finalizer_owner",symbol=name,compiled_va=ca,native_va=na,
                             compiled_finalizer=cfinal,native_finalizer=nfinal))

    for name,field,opcode in (("ClearAnyProc",0x34,b"\xa3"),("ChangeAnyProc",0x3F,b"\x89\x15"),("RefAnyProc",0x44,b"\xa3")):
        assert image_bytes(c,cinit+field-len(opcode),len(opcode))==opcode
        assert image_bytes(n,ninit+field-len(opcode),len(opcode))==opcode
        ca,na=ptr(c,cinit+field),ptr(n,ninit+field)
        assert reverse[ca]=="VariantView98af."+name
        result[ca]=na
        evidence.append(dict(kind="original_variant_runtime_callback_storage",symbol=name,compiled_va=ca,native_va=na,
                             native_initializer=ninit))

    hooks={}
    for i,role in enumerate(("Clear","AddRef","Copy","ToLStr","ToWStr")):
        offset=0x48+13*i
        ca,na=cinit+offset,ninit+offset
        a,b=image_bytes(c,ca,13),image_bytes(n,na,13)
        assert a[:1]==b[:1]==b"\xb8" and a[5:7]==b[5:7]==b"\x8b\x15"
        assert a[11:]==b[11:]==b"\x89\x02"
        assert reverse[ptr(c,ptr(c,ca+7))]=="System.Var"+role+"Proc"
        assert ptr(n,ptr(n,na+7))==0x8F2010+4*i
        hooks[role]=(ptr(c,ca+1),ptr(n,na+1))
    ca,na=hooks["ToWStr"]
    assert reverse[ca]=="VariantView98af._VarToWStr" and na==0x41D88C
    result[ca]=na
    evidence.append(dict(kind="registered_native_widestring_conversion_ABI",symbol=reverse[ca],
                         compiled_va=ca,native_va=na,native_initializer=ninit))

    croot,nroot=hooks["Clear"]
    a,b=image_bytes(c,croot,8),image_bytes(n,nroot,8)
    assert a[:2]==b[:2]==b"\x50\xe8" and a[6:]==b[6:]==b"\x58\xc3"
    cclear,nclear=direct_call(c,croot+1),direct_call(n,nroot+1)
    assert reverse[cclear]=="VariantView98af._VarClear" and nclear==0x419AEC
    ca,=[q.operands[0].imm for q in decode(image_bytes(c,cclear,19),cclear) if q.mnemonic=="call"]
    na,=[q.operands[0].imm for q in decode(image_bytes(n,nclear,19),nclear) if q.mnemonic=="call"]
    assert reverse[ca]=="VariantView98af.VarClearDeep" and na==0x419A70
    assert image_bytes(c,ca,10)==image_bytes(n,na,10)==bytes.fromhex("5356518bd8668b336683")
    result[ca]=na
    evidence.append(dict(kind="registered_native_deep_clear_delegate_ABI",symbol=reverse[ca],
                         compiled_va=ca,native_va=na,native_initializer=ninit,native_wrapper=nroot,
                         native_body=image_bytes(n,na,122).hex(),source_credit=0))

    # NullStrictConvert is the typed Boolean immediately preceding the
    # NullAsString storage in the original initialized data.
    ca=names["VariantView98af.NullStrictConvert"]
    na=ptr(n,nfinal+0x4E)-4
    assert ptr(c,cfinal+0x4E)-ca==4
    assert image_bytes(c,ca,4)==image_bytes(n,na,4)==bytes.fromhex("018d4000")
    result[ca]=na
    evidence.append(dict(kind="typed_null_policy_anchored_by_finalizer",symbol=reverse[ca],size=1,
                         compiled_va=ca,native_va=na))
    return result,evidence
