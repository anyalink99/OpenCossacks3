"""Complete the stock VCL constructor tails and one normal-path finally branch."""
from address_link import ansi_literal, address_fields, closed_cfg, decode, image_bytes, readonly_literal, relocation_types
from runtime_slots import call,slot

TAILS={
    'comctrls.ttoolbar.create':('ab00010002000000', ((35,432,4),(77,436,1)),()),
    'controls.twincontrol.create':('00000f000000', ((185,288,1),),()),
    'graphics.tfileformatslist.create':(
        '000000ffffffff03000000776d6600ffffffff03000000656d6600ffffffff0300000069636f00ffffffff03000000626d7000',
        (),((75,268,'wmf'),(111,280,'emf'),(147,292,'ico'),(183,304,'bmp'))),
    'extdlgs.topenpicturedialog.create':(
        'ffffffff0c0000005069637475726550616e656c00000000ffffffff0c000000506963747572654c6162656c00000000'
        'ffffffff0d00000050726576696577427574746f6e000000ffffffff0c00000050524556494557474c59504800000000'
        'ffffffff0a0000005061696e7450616e656c0000ffffffff080000005061696e74426f7800000000',
        (),((101,740,'PicturePanel'),(206,764,'PictureLabel'),(307,788,'PreviewButton'),
            (359,812,'PREVIEWGLYPH'),(461,836,'PaintPanel'),(587,856,'PaintBox'))),
}


def constructor(require, checker, image, entry, next_entry, size, handler, allocation, after, name, source):
    expected, read_constants, strings=TAILS[name]
    tail=bytes.fromhex(expected)
    end=entry+size
    require(next_entry==end+len(tail) and image_bytes(image,end,len(tail))==tail,
            'Different full procedure-local literal extent')
    relocs=relocation_types(image)
    require(not any(end<=a<next_entry for a in relocs),'Relocated bytes in the post-constructor literal area')
    code,graph,fields=checker(image,entry,end,size,handler,allocation,after)
    local={f.offset:f for f in fields if end<=f.target<next_entry}
    require(set(local)=={a for a,*_ in (*read_constants,*strings)},'Different constructor post-body constant operand set')
    for operand,offset,width in read_constants:
        field=local[operand]
        require(field.target==entry+offset and field.kind=='image_memory' and field.read_width==width
                and field.literal_read and readonly_literal(image,field.target,width) is not None,
                'Different complete scalar/style constant consumer')
    for operand,offset,expected in strings:
        field=local[operand]
        payload=ansi_literal(image,entry+offset)
        require(field.target==entry+offset and field.kind=='image_immediate' and payload
                and payload[8:-1]==expected.encode('ascii') and ("'"+expected+"'").casefold() in source.casefold(),
                'Different source-owned constructor AnsiString literal')
    graph['literal_tail_size']=len(tail)
    graph['literal_operands']=sorted(local)
    return code,graph,fields


def flip_children(require,image,entry,next_entry,size,handler):
    require(size==319 and next_entry==entry+320 and image_bytes(image,entry+319,1)==b'\x90',
            'Different FlipChildren fixed extent and alignment')
    code=image_bytes(image,entry,size)
    ins=decode(code,entry)
    by={i.address-entry:i for i in ins}
    require({i.address-entry for i in ins if 'fs:' in i.op_str}=={62,65,146},
            'Different complete FlipChildren segment instruction set')
    require(code[54:58]==bytes.fromhex('33d25568') and slot(image,entry+58)==entry+231
            and code[62:68]==bytes.fromhex('64ff32648922')
            and code[141:150]==bytes.fromhex('33c05a595964891068')
            and slot(image,entry+150)==entry+238,
            'Different exact FlipChildren registration, unlink or normal resume')
    require(code[230:232]==bytes.fromhex('c3e9') and
            entry+236+int.from_bytes(code[232:236],'little',signed=True)==handler and
            by[154].mnemonic==by[236].mnemonic=='jmp' and
            by[154].operands[0].imm==by[236].operands[0].imm==entry+204 and
            code[-1:]==b'\xc3','Different joint normal and exception cleanup continuation')
    fields=address_fields(ins,entry,image)
    closed_cfg(ins,entry,fields,(handler,))
    return code,dict(size=size,registration=54,unregister=141,cleanup=204,
                     handler=231,normal_resume=238,instruction_sizes=[i.size for i in ins]),fields


def callback(v,h,c,n,mapped,idr,rows,sources):
    found=[q for q in rows if q['va']==0x48E050]
    if not found:return {}
    r,=found
    require=h.require
    ca,=mapped[1,'controls.twincontrol.mainwndproc']
    va,=idr['controls.twincontrol.mainwndproc']
    maker_c,=mapped[1,'classes.makeobjectinstance']
    maker_n,=idr['classes.makeobjectinstance']
    text=sources['controls'].read_text(encoding='latin1')
    require('FObjectInstance := Classes.MakeObjectInstance(MainWndProc);' in text and
            'procedure TWinControl.MainWndProc(var Message: TMessage);' in text,
            'Different exact of-object callback signature')
    for image,base,entry,maker in ((c,r['compiled_va'],ca,maker_c),(n,r['va'],va,maker_n)):
        require(image_bytes(image,base+53,2)==b'\x53\x68' and slot(image,base+55)==entry
                and call(image,base+59)==maker and image_bytes(image,base+64,6)==bytes.fromhex('89838c010000'),
                'Different register receiver and object-instance method pointer construction')
    return {(ca,va):dict(kind='paired_TWndMethod_callback',method='TWinControl.MainWndProc',
                         declared_type='procedure(var Message: TMessage) of object',
                         receiver_register='ebx',address_operand=55,instance_field=0x18C)}
