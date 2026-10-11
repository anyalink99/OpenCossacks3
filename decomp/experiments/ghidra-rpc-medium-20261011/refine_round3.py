"""Final bounded feedback pass on nine near matches / address expressions."""
import copy
import json
from pathlib import Path
import re

here = Path(__file__).resolve().parent
previous = {r['name']: r for r in json.loads((here/'round2-fixed-submissions.json').read_text())}
names = ['005F0B34', '00568820', '00551BD8', '006B7F88', '005E1CE0',
         '006489A8', '004D8730', '0082AD50', '004E11A4']
rows = {v: copy.deepcopy(previous['sub_'+v]) for v in names}
def edit(va, old, new):
    assert old in rows[va]['source'], (va, old)
    rows[va]['source'] = rows[va]['source'].replace(old, new)

for offset in [0x20,0x24,0x28,0x2c,0x30,0x34]:
    edit('005F0B34', 'A.I[$%X div 4] := 0'%offset, 'A.S[$%X div 4] := 0.0'%offset)
edit('00568820', 'var D:PData; Negative:Integer;', 'var Negative:Integer; D:PData;')
edit('00551BD8', 'R:=R-Bound-1+A.I[$E4 div 4]; if Bound<R',
     'R:=R-Bound-1+A.I[$E4 div 4]; if R>Bound')
edit('00551BD8', 'Dec(R,Delta); if Bound>R', 'Dec(R,Delta); if R<Bound')
edit('006B7F88', 'Saved:array[0..0] of Integer;', 'Saved:Single;')
edit('006B7F88', 'Saved[0]:=Pool^.P[$54 div 4]^.I[5]', 'Saved:=Pool^.P[$54 div 4]^.S[5]')
edit('006B7F88', 'Pool^.P[$54 div 4]^.I[5]:=Saved[0]', 'Pool^.P[$54 div 4]^.S[5]:=Saved')
edit('005E1CE0', 'procedure sub_005E1CE0(var A:TData; B:PData);',
     'function sub_005E1CE0(var A:TData; B:PData):Integer;')
edit('005E1CE0', 'procedure dep_00898270(A,B:PData; Enabled:Boolean);',
     'function dep_00898270(A,B:PData; Enabled:Boolean):Integer;')
edit('005E1CE0', 'function dep_00898270(A,B:PData; Enabled:Boolean):Integer;\nbegin  end;',
     'function dep_00898270(A,B:PData; Enabled:Boolean):Integer;\nbegin Result:=0; end;')
edit('005E1CE0', 'dep_00898270(A.P[17],B^.P[17],True);',
     'Result:=dep_00898270(A.P[17],B^.P[17],True);')
edit('006489A8', ''' Value:=dep_0078E2D4(dep_00705D38(dep_00705944())^.P[$A8 div 4]);
 dep_0084DBF4(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]^.P[2],Value);''',
     ''' dep_0084DBF4(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]^.P[2],
  dep_0078E2D4(dep_00705D38(dep_00705944())^.P[$A8 div 4]));''')
edit('006489A8', 'TVector=array[0..2] of Cardinal;', 'TVector=array[0..2] of Cardinal; PVector=^TVector;')
edit('006489A8', 'V[0]:=Node^.U[1]; V[1]:=Node^.U[2]; V[2]:=Node^.U[3];',
     'V:=PVector(@Node^.B[4])^;')

# A typed pointer to row entries lets Inc express a four-byte step directly.
edit('004D8730', 'PInt64Value=^Int64;', 'PInt64Value=^Int64; PEntry=^PData;')
edit('004D8730', 'A,InputRows:PData; Start:Integer; OutputRows:PData;',
     'A:PData; InputRows:PEntry; Start:Integer; OutputRows:PEntry;')
edit('004D8730', 'var Width,X:Integer; Height,Remaining:Cardinal; Row,Src,Dst:PData;',
     'var Width:Integer; Height:Cardinal; X:Integer; Row:PEntry; Src,Dst:PByte; Remaining:Cardinal;')
edit('004D8730', 'while True do begin\n Dec(Count); if Count<0 then Break;',
     'for Count:=Count-1 downto 0 do begin')
edit('004D8730', 'Src:=Row^.P[0]^.P[Start]; Dst:=PData(Integer(OutputRows^.P[0])+X); Remaining:=Height;',
     'Src:=PByte(Row^^.P[Start]); Dst:=PByte(Integer(OutputRows^)+X); Remaining:=Height;')
edit('004D8730', 'Dst^.B[0]:=Src^.B[0]; Src:=PData(Integer(Src)+1);',
     'Dst^:=Src^; Inc(Src);')
edit('004D8730', 'Dst:=PData(Integer(Dst)+Width);', 'Inc(Dst,Width);')
edit('004D8730', 'Row:=PData(Integer(Row)+4)', 'Inc(Row)')
edit('004D8730', 'OutputRows:=PData(Integer(OutputRows)+4)', 'Inc(OutputRows)')

# Address-of-field expressions avoid temporary integer pointer arithmetic.
source=rows['0082AD50']['source']
source=re.sub(r'Pointer\(Integer\(A\)\+(\d+)\)', r'@A^.B[\1]', source)
source=source.replace('PData(Integer(A)+$C4)', 'PData(@A^.B[$C4])')
source=source.replace('Pointer(Integer(D)+48+I*12)', '@D^.B[48+I*12]')
source=source.replace('Pointer(Integer(D)+I*12)', '@D^.B[I*12]')
rows['0082AD50']['source']=source

# Keep the previous call result live across a case that may have no branch.
edit('004E11A4', 'case A^.I[$3C div 4] of', 'case A^.I[$3C div 4] of')
edit('004E11A4', 'else Result:=dep_004E0D18(A,0); end;',
     '0,1,2,4,6..MaxInt:Result:=dep_004E0D18(A,0); end;')

path=here/'round3-submissions.json'
if path.exists(): raise SystemExit('Never overwrite recorded submissions')
path.write_text(json.dumps(list(rows.values()),indent=2)+'\n',encoding='utf-8')
