"""Second bounded pass; recorded source corrections, acceptance unchanged."""
import copy
import json
from pathlib import Path
import re
from propose import HERE, TYPES, items, add

PILOT=HERE.parents[1]/'.local/ghidra-rpc-medium-20261011'
original={r['name']:r for r in json.loads((HERE/'round1-submissions.json').read_text())}
report=json.loads((PILOT/'round1/report.json').read_text())
rows={r['name']:copy.deepcopy(original[r['name']]) for r in report['rows'] if r['status']=='rejected'}


def edit(va, old, new):
    row=rows['sub_'+va]
    if old not in row['source']: raise ValueError('Missing fragment: '+va+' '+old)
    row['source']=row['source'].replace(old,new)


def replacement(va, sig, body, locals='', types='', deps=(), note=''):
    add(va,sig,body,locals,deps=deps,types=types,note=note)
    rows['sub_'+va]=items[-1]


# PData is an overlay structure, not a pointer to a four-byte table entry.
# Correct every pointer-step hypothesis explicitly; never change the first pass.
for row in rows.values():
    for name in ['InputRows','OutputRows','Row','Outputs','P1','P2','PS','Plane']:
        row['source']=row['source'].replace('Inc('+name+')',name+':=PData(Integer('+name+')+4)')

edit('005F0B34','A.D[1] := 0','A.Q[1] := 0')
for offset in [0x20,0x24,0x28,0x2c,0x30,0x34]:
    edit('005F0B34','A.S[$%X div 4]'%offset,'A.I[$%X div 4]'%offset)
for offset in [0x38,0x40,0x48,0x50,0x58]:
    edit('005F0B34','A.Q[$%X div 8]'%offset,'A.D[$%X div 8]'%offset)
edit('00568820','var D:PData;','var D:PData; Negative:Integer;')
edit('00568820',' A.I[$BC div 4] := -1; D := A.P[$A0 div 4];',
     ' Negative:=-1; A.I[$BC div 4] := Negative; D := A.P[$A0 div 4];')
edit('00568820','then D^.I[$124 div 4] := -1','then D^.I[$124 div 4] := Negative')
replacement('00551BD8','function @(var A:TData):Integer',
    '''case A.B[$104] of
2,3: begin R:=A.I[$F0 div 4]+1; Bound:=A.I[$E8 div 4]; if Bound<R then begin
 R:=R-Bound-1+A.I[$E4 div 4]; if Bound<R then R:=Bound; end; end;
0,1: begin R:=A.I[$F0 div 4]+1; Bound:=A.I[$E8 div 4]; if Bound<R then R:=Bound; end;
4,5: begin R:=A.I[$F0 div 4]-1; Bound:=A.I[$E4 div 4]; if Bound>R then begin
 Delta:=Bound-R-1; R:=A.I[$E8 div 4]; Dec(R,Delta); if Bound>R then R:=Bound; end; end;
else R:=A.I[$F0 div 4]; end; Result:=R;''','var R,Bound,Delta:Integer;')
edit('008A3388','begin Result:=9; Exit; end','begin R:=9; Result:=R; Exit; end')
edit('004D5F90','var D:PData; N:Integer;','var D:PData; N,First:Integer;')
edit('004D5F90','D:=A^.P[$D8 div 4]; N:=A^.I[$13C div 4];',
     'D:=A^.P[$D8 div 4]; First:=D^.I[$24 div 4]; N:=A^.I[$13C div 4];')
edit('004D5F90','(D^.I[$24 div 4]<>N)','(First<>N)')
edit('007080FC','unit PilotUnit;','unit PilotUnit;\n{$W+}')
edit('006B7F88','Saved:Integer;','Saved:array[0..0] of Integer;')
edit('006B7F88','Saved:=','Saved[0]:=')
edit('006B7F88',':=Saved;',':=Saved[0];')
edit('004E11A4','procedure sub_004E11A4(A:PData);','function sub_004E11A4(A:PData):Integer;')
for target in ['004E0D18','004E0D48','004E0D68']:
    edit('004E11A4','procedure dep_'+target+'(A:PData; Value:Integer);',
         'function dep_'+target+'(A:PData; Value:Integer):Integer;')
    edit('004E11A4','begin  end;','begin Result:=0; end;') if 'begin  end;' in rows['sub_004E11A4']['source'] else None
    # Assign the return values only inside the root body, not stub definitions.
    source=rows['sub_004E11A4']['source']
    head,body=source.rsplit('function sub_004E11A4(A:PData):Integer;',1)
    body=body.replace('dep_'+target+'(', 'Result:=dep_'+target+'(')
    rows['sub_004E11A4']['source']=head+'function sub_004E11A4(A:PData):Integer;'+body
edit('005E1CE0','procedure sub_005E1CE0(A,B:PData);','procedure sub_005E1CE0(var A:TData; B:PData);')
edit('005E1CE0','A^.','A.')
for offset in [0xc0,0xd0,0xe0,0xf0]:
    edit('0055CBD0','PVector4(Integer(A)+%d)^'%offset,'PVector4(@A^.B[%d])^'%offset)
edit('0055CBD0','Pointer(Integer(A)+$100)','@A^.B[$100]')
for offset in [0x64,0x70]:
    edit('00732BDC','Pointer(Integer(Obj)+$%X)'%offset,'@Obj^.B[$%X]'%offset)
edit('00732BDC','if A^.B[$E8]<>3 then Exit;','if A^.B[$E8]<>3 then begin Result:=True; Exit; end;')
edit('008B4B60','Saved:Integer;','Saved:Boolean;')
edit('008B4B60','function dep_008BCCE0(A:PData):Integer;','function dep_008BCCE0(A:PData):Boolean;')
edit('008B4B60','procedure dep_008BCCEC(A:PData; Value:Integer);','procedure dep_008BCCEC(A:PData; Value:Boolean);')
edit('008B4B60','begin Result:=0; end;','begin Result:=False; end;')
edit('008B4B60','dep_008BCCEC(A,0)','dep_008BCCEC(A,False)')
for offset in [0x3e8,0x3f0,0x3f8,0x400,0x408,0x410,0x420]:
    edit('008B4B60','A^.Q[%d]:=0'% (offset//8),'A^.D[%d]:=0'%(offset//8))

# More faithful lexical layout for the pixel-conversion loops: row pointers
# are local copies and the decrement is performed in the loop condition.
for va in ['004E30B4','004E2FAC','004D8730']:
    source=rows['sub_'+va]['source']
    source=source.replace('while Count>0 do begin','while True do begin\n Dec(Count); if Count<0 then Break;')
    source=source.replace('end; Dec(Count);','end;')
    source=source.replace('OutputRows)+4); Dec(Count);','OutputRows)+4);')
    rows['sub_'+va]['source']=source

if __name__=='__main__':
    path=HERE/'round2-submissions.json'
    if path.exists():raise SystemExit('Never overwrite recorded submissions')
    path.write_text(json.dumps(list(rows.values()),indent=2)+'\n',encoding='utf-8')
    print('candidates',len(rows))
