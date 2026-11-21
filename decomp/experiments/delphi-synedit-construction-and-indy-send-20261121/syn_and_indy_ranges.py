"""Recheck the exact Indy managed cleanup and SynEdit constructor set literal."""
import re
from hashlib import sha256

from address_link import address_fields, closed_cfg, decode, image_bytes, relocation_types
from runtime_slots import slot


def send_to(require, pe, start, upper, finally_at):
    size = 205
    require(upper == start + 208 and image_bytes(pe,start + size,3) == b'\x8d\x40\x00',
            'Different complete Indy SendTo MAP extent')
    value = image_bytes(pe,start,size)
    require(value[:12] == bytes.fromhex('558bec6a006a005333db5568')
            and slot(pe,start + 12) == start + 191 and value[16:22] == bytes.fromhex('64ff33648923'),
            'Different two managed AnsiString locals or registered EBX frame')
    require(value[164:173] == bytes.fromhex('33c05a595964891068') and slot(pe,start + 173) == start + 198,
            'Different normal Indy SendTo exception frame leave')
    require(value[177:185] == bytes.fromhex('8d45f8ba02000000') and
            value[190:192] == b'\xc3\xe9' and start + 196 + int.from_bytes(value[192:196], "little", signed=True) == finally_at
            and value[196:] == bytes.fromhex('ebeb5b59595dc20800'),
            'Different shared managed cleanup and RET 8')
    instructions = decode(value,start)
    require({i.address - start for i in instructions if 'fs:' in i.op_str} == {16,19,169},
            'Different complete Indy segment instruction set')
    fields = address_fields(instructions,start,pe)
    closed_cfg(instructions,start,fields,(finally_at,))
    return value,dict(registration=8,unlink=164,handler=191,cleanup=177,return_pop=8,
                      managed_locals=2,instruction_sizes=[i.size for i in instructions]),fields


def highlighter(require, ctor, pe, start, upper, finally_at, create_at, after_at, declarations):
    size = 138
    require(upper == start + 172 and image_bytes(pe,start + size,2) == bytes(2),
            'Different source-owned SynEdit set literal extent')
    group, = re.findall(r'^\s*TSynWordBreakChars\s*=\s*\[(.+?)\];',declarations,re.M|re.S)
    tokens = re.findall(r"'(?:[^'\r\n]|'')+'",group)
    remainder = re.sub(r"'(?:[^'\r\n]|'')+'", '', group)
    require(tokens and set(remainder)<=set(', \t\r\n'), 'Different finite SynEdit word-break set declaration')
    words = [token[1:-1].replace("''","'") for token in tokens]
    require(all(len(word)==1 and ord(word)<256 for word in words),'Invalid character set declaration')
    expected = sum(1 << ord(word) for word in set(words)).to_bytes(32,'little')
    reloc = relocation_types(pe)
    target = start+140
    section = pe.get_section_by_rva(target-pe.OPTIONAL_HEADER.ImageBase)
    require(section and not section.Characteristics&0x80000000 and
            image_bytes(pe,target,32)==expected and not any(at in reloc for at in range(start+size,upper)),
            'Different entire 32-byte immutable SynEdit character set')
    code,cfg,fields=ctor.bounded(pe,start,start+size,size,finally_at,create_at,after_at)
    require(slot(pe,start+37)==target and code[33:37]==bytes.fromhex('8d7b3dbe')
            and code[41:48]==bytes.fromhex('b908000000f3a5'),
            'Different typed character set copy width and receiver offset')
    cfg.update(literal_sha256=sha256(expected).hexdigest(), literal_width=32, literal_operand=37)
    return code,cfg,fields
def notify_ctor(require, pe, start, upper, allocate, after):
    require(upper == start + 60, 'Different SynEdit event-chain constructor boundary')
    value = image_bytes(pe,start,60)
    fixed = bytes.fromhex('53565784d2740883c4f0e8000000008bf18bda8bf833d28bc7e8000000008977108bc784db740fe800000000648f050000000083c40c8bc75f5e5bc3')
    actual = bytearray(value)
    for at in (11,26,40):
        actual[at:at + 4] = bytes(4)
    require(bytes(actual) == fixed and start + 15 + int.from_bytes(value[11:15],'little',signed=True) == allocate
            and start + 44 + int.from_bytes(value[40:44],'little',signed=True) == after,
            'Different frame-free constructor ABI, sender store or allocation flag')
    instructions = decode(value,start)
    fields = address_fields(instructions,start,pe)
    closed_cfg(instructions,start,fields)
    return value,dict(class_create=10,after_construction=39,fs_unlink=44,self_register='edi',
                      sender_register='esi',sender_offset=16,callee_saves=['ebx','esi','edi'],
                      instruction_sizes=[i.size for i in instructions]),fields


def event_chain(v, helper, c, n, mapped, idr, source, rows):
    require=helper.require
    owner,candidate=(rows[at] for at in (0x8A255C,0x8A4ECC))
    c_origin,n_origin=owner['compiled_va'],owner['va']
    c_ctor,n_ctor=candidate['compiled_va'],candidate['va']
    types=v.s.class_identity(c,n,'TSynNotifyEventChain')
    require(idr['syneditmiscclasses.tsynnotifyeventchain.create']=={n_ctor}
            and mapped[1,'syneditmiscclasses.tsynnotifyeventchain.createex']=={c_ctor}
            and 'fAttrChangeHooks := TSynNotifyEventChain.CreateEx(Self);' in source,
            'Different independently named SynEdit class constructor')
    for pe,root,ctor,vmt in zip((c,n),(c_origin,n_origin),(c_ctor,n_ctor),types):
        prefix=image_bytes(pe,root+78,5)
        opcode=image_bytes(pe,root+87,5)
        require(prefix == bytes.fromhex('8bcbb201a1') and slot(pe,slot(pe,root+83))==vmt
                and opcode[:1]==b'\xe8' and root+92+int.from_bytes(opcode[1:],'little',signed=True)==ctor
                and image_bytes(pe,root+92,3)==b'\x89\x43\x34',
                'Different class, receiver or constructor call in SynEdit owner')
    role=dict(kind='typed_TSynNotifyEventChain_sender_constructor',class_tables=types,
              outer_source=owner['source']['declaration'],caller_native=n_origin,call_offset=87,
              receiver='Self',argument_type='TObject')
    return (c_ctor,n_ctor),role
