import json
from pathlib import Path
D=Path(__file__).parent
first=json.loads((D/'submissions-pass1.json').read_text())
rows=[]
for p in first:
    p=dict(p);s=p['source']
    if p['name']=='sub_005E9480':
        s=s.replace('type PByte=^Byte;', 'type PBytes=^TBytes; TBytes=array[0..65535] of Byte;')
        s=s.replace('PByte(Integer(Frame)-9)^','PBytes(Frame)^[-9]')
    elif p['name']=='sub_005EE31C':
        s=s.replace('if (Self^.Items <> nil) and (Index < Self^.Count) then Result := Self^.Items^[Index+1] else Result := Self^.DefaultValue;',
                    'if (Self^.Items = nil) or (Index >= Self^.Count) then Result := Self^.DefaultValue else Result := Self^.Items^[Index+1];')
    elif p['name']=='sub_008BB030':
        s=s.replace('type PPChar=^PChar; PByte=^Byte; PPointer=^Pointer;',
                    'type PPtrs=^TPtrs; TPtrs=array[0..65535] of Pointer; PBytes=^TBytes; TBytes=array[0..65535] of Byte;')
        s=s.replace('PPChar(Integer(Frame)-4)^','PChar(PPtrs(Frame)^[-1])')
        s=s.replace('PByte(Integer(Frame)-5)^','PBytes(Frame)^[-5]')
        s=s.replace('PPointer(Integer(Frame)-12)^','PPtrs(Frame)^[-3]')
    else:continue
    p['source']=s;rows.append(p)
    (D/'proposed-source'/(p['name']+'-pass2.pas')).write_text(s,encoding='utf-8')
(D/'submissions-pass2.json').write_text(json.dumps(rows,indent=2),encoding='utf-8')
