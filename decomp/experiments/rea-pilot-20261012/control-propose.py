"""Independent no-REA control. Reads frozen sources and previous assembly only."""
import json
from pathlib import Path
P=Path(__file__).resolve().parent
rows=json.loads((P/'baseline-submissions.json').read_text())
by={r['name']:r for r in rows}
def edit(va,a,b):
 r=by['sub_'+va]; assert a in r['source'], (va,a)
 r['source']=r['source'].replace(a,b)
 r['note']='No-REA control: source-level compiler hypothesis, frozen original evidence only.'
edit('00568820','var Negative:Integer; D:PData;','var D:PData; Negative:Integer;')
edit('004E11A4','0,1,2,4,6..MaxInt:Result:=dep_004E0D18(A,0);','else Result:=dep_004E0D18(A,0);')
edit('004E11A4','sub_004E11A4(A:PData):Integer;','sub_004E11A4(A:PData; Unused:Integer):Integer;')
edit('007468C4','var Left,Right:PData;','var Right:PData; LeftBox:array[0..0] of PData;')
edit('007468C4','Left','LeftBox[0]')
edit('007468C4','LeftBox[0]Box:','LeftBox:')
edit('005E1CE0','var A:TData; B:PData','A:PData; const B:TData')
edit('005E1CE0','B^.','B.')
edit('005E1CE0','A.','A^.')
edit('005E1CE0','if B<>nil','if @B<>nil')
edit('006489A8','TVector=array[0..2] of Cardinal; PVector=^TVector;','TVector=array[0..2] of Cardinal; PVector=^TVector; TNodeVector=packed record Pad:Cardinal; V:TVector; end; PNodeVector=^TNodeVector;')
edit('006489A8','V:=PVector(@Node^.B[4])^;','V:=PNodeVector(Node)^.V;')
edit('004E30B4','PInt64Value=^Int64;','PInt64Value=^Int64; TColorTable=packed record R,G,B:array[0..255] of Integer; end; PColorTable=^TColorTable; PEntry=^PData;')
edit('004E30B4','A,InputRows,OutputRows:PData','A:PData; InputRows,OutputRows:PEntry')
edit('004E30B4','var Table,Src,Dst:PData; Width,J:Cardinal; R,G,B:Integer;','var Src,Dst:PData; R,G,B:Integer; Width:Cardinal; J:Cardinal; Table:PColorTable;')
edit('004E30B4','Table:=A^.P[$15C div 4]^.P[2]','Table:=PColorTable(A^.P[$15C div 4]^.P[2])')
edit('004E30B4','Src:=InputRows^.P[0]; InputRows:=PData(Integer(InputRows)+4); Dst:=OutputRows^.P[0]^.P[Start];','Src:=InputRows^; Inc(InputRows); Dst:=OutputRows^^.P[Start];')
edit('004E30B4','(Table^.I[R]+Table^.I[256+G]+Table^.I[512+B]) shr 16','(Table^.R[R]+Table^.G[G]+Table^.B[B]) div 65536')
edit('004D8730','for Count:=Count-1 downto 0 do begin','for Count:=Count downto 1 do begin')
edit('004D8730','Src:=PByte(Row^^.P[Start]); Dst:=PByte(Integer(OutputRows^)+X); Remaining:=Height;','Dst:=PByte(Integer(OutputRows^)+X); Remaining:=Height; Src:=PByte(Row^^.P[Start]);')
edit('0082AD50','TVector=array[0..2] of Cardinal;','TVector=array[0..2] of Cardinal; PVector=^TVector;')
edit('0082AD50','D^.I[12+I*3]:=Temp[0]; D^.I[13+I*3]:=Temp[1]; D^.I[14+I*3]:=Temp[2];','PVector(@D^.I[I*3+12])^:=Temp;')
dest=P/'control-round1-submissions.json'
assert not dest.exists()
dest.write_text(json.dumps(rows,indent=2)+'\n')
