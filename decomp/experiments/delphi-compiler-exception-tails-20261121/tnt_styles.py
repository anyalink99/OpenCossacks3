"""Verify the complete local button edge arrays and their only consumers."""
from struct import pack

import capstone
from capstone.x86_const import X86_OP_MEM
from address_link import relocation_types


def recover(v,helper,c,native,mapped,row):
    source=(v.D/'recovered/pascal-fast-tnt-112/TntButtons.pas').read_text(encoding='latin1')
    procedure=source.split('procedure TTntSpeedButton.PaintButton;',1)[1].split('\nprocedure ',1)[0]
    helper.require('DownStyles: array[Boolean] of Integer = (BDR_RAISEDINNER, BDR_SUNKENOUTER);' in procedure
                   and 'FillStyles: array[Boolean] of Integer = (BF_MIDDLE, 0);' in procedure
                   and 'DownStyles[FState in [bsDown, bsExclusive]]' in procedure
                   and 'FillStyles[Transparent] or BF_RECT' in procedure,
                   'Different typed local TNT edge array declarations')
    out={}
    va,ca=row['va'],row['compiled_va']
    for label,off,values in (('FillStyles',778,(0x800,0)),('DownStyles',805,(4,2))):
        expected=pack('<2I',*values)
        displays=[]
        for pe,root,items in ((c,ca,row['compiled_fields']),(native,va,row['native_fields'])):
            field,=(q for q in items if q['offset']==off)
            address=field['target']
            helper.require(field['kind']=='image_memory' and field['width']==4 and field['read_width']==0
                           and v.image_bytes(pe,address,8)==expected,'Different Boolean indexed edge table')
            offsets={site for site,kind in relocation_types(pe).items()
                     if kind==3 and v.image_bytes(pe,site,4)==pack('<I',address)}
            helper.require(offsets=={root+off},'Unexpected consumer of local TNT edge styles')
            # The direct absolute address field belongs to an unchanged indexed read
            # with a scale and operand width of four, never to a write.
            cs=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
            cs.detail=True
            op=next(ins for ins in cs.disasm(v.image_bytes(pe,root+off-3,7),root+off-3,count=1))
            helper.require(op.address+op.disp_offset==root+off and any(
                q.type==X86_OP_MEM and not q.mem.base and q.mem.index and q.mem.scale==4 and q.size==4
                and q.access&capstone.CS_AC_READ and not q.access&capstone.CS_AC_WRITE for q in op.operands),
                'Different indexed read of compiled TNT edge table')
            displays.append(address)
        aa,bb=displays
        helper.require(aa in mapped[2,'tntbuttons.'+label.casefold()],'Different MAP table symbol')
        out[aa,bb]=dict(kind='paired_source_scoped_tnt_boolean_style_array',symbol=label,offset=off,
                         values=list(values),width=8,owner=va)
    return out
