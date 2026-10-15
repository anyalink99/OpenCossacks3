"""Second and final no-REA control pass; all ten targets retained."""
import json
from pathlib import Path
P=Path(__file__).resolve().parent
rows=json.loads((P/'control-round1-submissions.json').read_text())
baseline={r['name']:r for r in json.loads((P/'baseline-submissions.json').read_text())}
by={r['name']:r for r in rows}
def edit(va,a,b):
 r=by['sub_'+va]; assert a in r['source'], (va,a)
 r['source']=r['source'].replace(a,b)
def reset(va): by['sub_'+va]['source']=baseline['sub_'+va]['source']
edit('00568820','sub_00568820(var A:TData);','sub_00568820(var A:TData; Negative:Integer);')
edit('00568820','var D:PData; Negative:Integer;','var D:PData;')
edit('004E11A4','sub_004E11A4(A:PData; Unused:Integer):Integer;','sub_004E11A4(A:PData; Unused,Selector:Integer):Integer;')
edit('004E11A4','case A^.I[$3C div 4] of','Selector:=A^.I[$3C div 4]; case Selector of')
reset('007468C4')
edit('007468C4','var Left,Right:PData;','var Left,Right:PData;')
edit('007468C4','A,Node:PData; Value:Integer','A:PData; var Node:TData; Value:Integer')
edit('007468C4','Node^.','Node.')
edit('007468C4','Left:=Node;','Left:=@Node;')
reset('005E1CE0')
edit('005E1CE0','var A:TData; B:PData','A:PData; B:PData; Spare:Integer')
edit('005E1CE0','A.','A^.')
edit('005E1CE0','function sub_005E1CE0','procedure sub_005E1CE0')
edit('005E1CE0','Spare:Integer):Integer;','Spare:Integer);')
edit('005E1CE0','Result:=dep_00898270','Spare:=dep_00898270')
edit('004D8730','for Count:=Count downto 1 do begin','while Count>0 do begin')
edit('004D8730','Inc(Start); Inc(OutputRows);','Inc(Start); Inc(OutputRows); Dec(Count);')
edit('004E30B4','var Src,Dst:PData; R,G,B:Integer; Width:Cardinal; J:Cardinal; Table:PColorTable;','var Src,Dst:PData; R,G,B:Integer; Width:Cardinal; Table:PColorTable; J:Cardinal;')
edit('004E30B4','(Table^.R[R]+Table^.G[G]+Table^.B[B]) div 65536','(Table^.R[R]+Table^.G[G]+Table^.B[B]) shr 16')
dest=P/'control-round2-submissions.json'
assert not dest.exists()
dest.write_text(json.dumps(rows,indent=2)+'\n')
