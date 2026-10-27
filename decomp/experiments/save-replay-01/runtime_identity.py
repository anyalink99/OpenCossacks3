"""Named stock-runtime span identities and their specific exception resume ABI.

These are ABI identities, not Pascal/body proofs or replacement code. External
runtime references are not proved as recovered source. Internal targets and all
non-address bytes are retained, and the native correspondence must be unique.
"""
import struct
from address_link import address_fields,decode,image_bytes,LinkFailure,sha

RUNTIME_ENTRIES={'finally':('System.@HandleFinally',0x404d1c),
                 'any_except':('System.@HandleAnyException',0x404a68),
                 'done_except':('System.@DoneExcept',0x404dd0),
                 'array_clear':('System.@LStrArrayClr',0x405424)}

def normalized(pe,code,at):
    fields=address_fields(decode(code,at),at,pe);data=bytearray(code)
    for f in fields:
        if at<=f.target<at+len(code):
            if f.relative:continue
            data[f.offset:f.offset+f.width]=(f.target-at).to_bytes(f.width,'little')
        else:data[f.offset:f.offset+f.width]=bytes(f.width)
    return bytes(data),[(f.offset,f.width,f.kind,f.relative,f.read_width,f.literal_read)for f in fields]

def verify(compiled,native,entries):
    names={r['symbol']:r['address']for r in entries if r['segment']==1}
    c_runtime={key:names[name]for key,(name,at)in RUNTIME_ENTRIES.items()}
    n_runtime={key:at for key,(name,at)in RUNTIME_ENTRIES.items()}
    evidence=[]
    for role in ['any_except','done_except']:
        name,target=RUNTIME_ENTRIES[role];at=names[name]
        upper=min(r['address']for r in entries if r['segment']==1 and r['address']>at)
        code=image_bytes(compiled,at,upper-at);key,layout=normalized(compiled,code,at)
        raw=image_bytes(native,target,len(code));native_key,native_layout=normalized(native,raw,target)
        if key!=native_key or layout!=native_layout:raise LinkFailure('nested_runtime_span_identity_changed',name)
        # Search the longest fixed byte run; validate complete normalized spans
        # only at its candidate hits. This is independent of the expected VA.
        masks=set()
        for f in address_fields(decode(code,at),at,compiled):
            if not(at<=f.target<at+len(code))or not f.relative:
                masks.update(range(f.offset,f.offset+f.width))
        runs=[];begin=0
        for pos in range(len(code)+1):
            if pos==len(code)or pos in masks:
                if pos>begin:runs.append((begin,code[begin:pos]))
                begin=pos+1
        offset,needle=max(runs,key=lambda x:len(x[1]))
        if len(needle)<8:raise LinkFailure('nested_runtime_identity_too_short')
        candidates=set()
        for section in native.sections:
            if not section.Characteristics&0x20000000:continue
            data=section.get_data();hit=data.find(needle)
            while hit>=0:
                address=native.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+hit-offset
                if address>=native.OPTIONAL_HEADER.ImageBase+section.VirtualAddress:
                    try:
                        candidate=image_bytes(native,address,len(code));other,other_layout=normalized(native,candidate,address)
                        if other==key and other_layout==layout:candidates.add(address)
                    except ValueError:pass
                hit=data.find(needle,hit+1)
        if candidates!={target}:raise LinkFailure('nested_runtime_identity_not_unique',name)
        # Explicitly establish the ABI that supplies the only new CFG entry.
        if role=='any_except':
            signature=bytes.fromhex('8b5f04c74704')
            pos=code.find(signature)
            if pos<0 or code.find(signature,pos+1)>=0:raise LinkFailure('nested_runtime_resume_abi_missing')
            if code[pos+10:pos+13]!=bytes.fromhex('83c305')or code[pos+13]!=0xe8 or code[pos+18:pos+20]!=bytes.fromhex('ffe3'):
                raise LinkFailure('nested_runtime_handler_plus_five_changed')
            npos=raw.find(signature)
            if npos!=pos or raw[pos+10:pos+13]!=bytes.fromhex('83c305')or raw[pos+18:pos+20]!=bytes.fromhex('ffe3'):
                raise LinkFailure('nested_native_resume_abi_changed')
        else:
            signature=bytes.fromhex('5a8b64242c31c059648908585de8')
            pos=code.find(signature)
            if pos<0 or code[pos+18:pos+20]!=bytes.fromhex('ffe2') or raw.find(signature)!=pos:
                raise LinkFailure('nested_done_except_return_abi_changed')
        evidence.append({'symbol':name,'role':role,'native_entry':target,'named_compiled_map_span':upper-at,
          'native_span_sha256':sha(raw),'compiled_span_sha256':sha(code),'normalized_span_sha256':sha(key),
          'unique_native_correspondence':True,'resume_delta':5 if role=='any_except'else None,
          'source_credit':False,'scope':'stock runtime ABI span identity; no helper implementation installed or counted'})
    return c_runtime,n_runtime,evidence
