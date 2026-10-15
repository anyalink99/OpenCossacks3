"""LLM-authored observational Pascal, generated only after immutable preflight."""
from run import *
types='type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;'
rows=[]
def add(va,decl,body,locals='',deps=()):
 name='sub_%08X'%va
 declarations='\n'.join(d[0] for d in deps)
 implementations='\n'.join(d[0]+'\nbegin '+d[1]+' end;' for d in deps)
 source='unit PilotUnit;\ninterface\n{$R-}{$Q-}{$B-}\n'+types+'\n'+declarations+'\n'+decl.format(name=name)+'\nimplementation\n'+implementations+'\n'+decl.format(name=name)+'\n'+locals+'\nbegin\n'+body+'\nend;\nend.\n'
 rows.append({'name':name,'source':source,'dependencies':[{'name':d[2],'va':d[3]} for d in deps]})
add(0x4ED24C,'function {name}(P:PChar):Boolean;','Result := Ord(P[$1F]) in [13..14];')
add(0x41848C,'function {name}(A,B,C,D:Integer):Longword; stdcall;','Result := $80004001;')
add(0x62183C,'procedure {name}(P:PChar; V:Byte);','P[$18] := Char(V); PInteger(P+$10)^ := 0;')
add(0x48CDB8,'procedure {name};','')
add(0x7B257C,'function {name}(P:PInts; Index:Integer):Integer;',
 'if (Index >= 0) and ((Index shl 2) <= PInts(P^[71])^[3]-4) then Result := PInts(PInts(P^[71])^[2])^[Index shl 2] else Result := 0;')
add(0x4A3858,'function {name}(A,B:PInts):Boolean;','Result := (B^[0]=A^[0]) and (B^[1]=A^[1]) and (B^[2]=A^[2]);')
add(0x6BB9F4,'function {name}(P:PChar):Boolean; stdcall;','if P<>nil then Result := Boolean(P[$31]) else Result := False;')
add(0x8A8BA8,'function {name}(P:PInts):Integer;','Result := PInts(P^[1])^[2] div 2;')
add(0x8A2E98,'function {name}(P:PChar; var Count:Integer):Boolean;',
 "Count := 0; if P=nil then begin Result:=False; Exit end; while (P^<>#0) and (P^<>#9) do begin Inc(Count); Inc(P) end; Result:=P^=#9;")
add(0x50FED0,'procedure {name}(P:PChar);',
 'N:=4; Q:=PInts(P+4); repeat Temp:=Q^[0]; Q^[0]:=Q^[1]; Q^[1]:=Temp; Inc(PChar(Q),12); Dec(N) until N=0;',
 'var N,Temp:Integer; Q:PInts;')
add(0x4E3598,'procedure {name}(P:PPtrs; Count,First,Last:Integer);',
 'Length:=Last-First; if Length>0 then begin I:=0; while I<Count do begin Q:=P^[I]+First; V:=Q[-1]; N:=Length; while N>0 do begin Q^:=V; Inc(Q); Dec(N) end; Inc(I) end end;',
 'var Length,I,N:Integer; Q:PChar; V:Char;')
add(0x82F490,'procedure {name}(P:PInts);',
 'for I:=0 to P^[1]-1 do for J:=0 to P^[2]-1 do begin PInts(PInts(P^[12])^[I])^[J]:=0; PInts(PInts(P^[13])^[I])^[J]:=0 end;',
 'var I,J:Integer;')
root=('function GetRoot:PInts;', 'Result:=nil;', 'GetRoot',0x705944)
pool=('function GetPool(P:Integer):Integer;', 'Result:=0;', 'GetPool',0x7E5FA8)
remove=('procedure RemoveNode(P,Index:Integer);', '', 'RemoveNode',0x7E4A64)
add(0x68AE98,'procedure {name}(Index:Integer); stdcall;',
 'RemoveNode(GetPool(PInts(PInts(PInts(GetRoot^[19])^[23])^[1])^[23]),Index);',deps=(root,pool,remove))
item=('function GetItem(P:Integer; Index:Integer):Integer;', 'Result:=0;', 'GetItem',0x424D50)
add(0x8A6BF4,'function {name}(P:PInts):Integer;',
 'Result:=0; List:=P^[4]; Index:=PInts(List)^[2]-1; if Index>=0 then Result:=GetItem(List,Index);',
 'var List,Index:Integer;',deps=(item,))
node=('function GetNode(P:PInts; Handle:Integer):PInts;', 'Result:=nil;', 'GetNode',0x7063AC)
find=('function Find(P:Integer; Node:PInts):Integer;', 'Result:=-1;', 'Find',0x424DAC)
add(0x68AA98,'function {name}(A,B:Integer):Boolean; stdcall;',
 'GetPool(PInts(PInts(PInts(GetRoot^[19])^[23])^[1])^[23]); X:=GetNode(GetRoot,A); Y:=GetNode(GetRoot,B); if (X<>nil) and (Y<>nil) then begin if (Find(X^[10],Y)+1>0) or (Find(Y^[10],X)+1>0) then Result:=True else Result:=False end else Result:=False;',
 'var X,Y:PInts;',deps=(root,pool,node,find))
one=('procedure SetValue(P,V:Integer);', '', 'SetValue',0x89E038)
two=('procedure Notify(V,P,Zero:Integer);', '', 'Notify',0x820B94)
add(0x81FA78,'procedure {name}(P:PInts; V:Integer; Flag:Boolean);',
 'SetValue(P^[2],V); if Flag then Notify(V,Integer(P),0);',deps=(one,two))
full=pilot.read(OUT/'selection.json')
for r in rows:
 e=pilot.read(OUT/'evidence'/(r['name']+'.json'))
 assert e['preflight']['status']=='supported'
write_json(OUT/'pass1-submissions.json',rows)
subset={**full,'functions':[r for r in full['functions'] if r['name'] in {p['name'] for p in rows}], 'count':len(rows),'parent_selection_sha256':sha((OUT/'selection.json').read_bytes()),'scope':'Supported compilation subset; immutable parent remains 24'}
write_json(OUT/'compilation-subset.json',subset);write_json(SCRATCH/'selection.json',subset)
print('proposals',len(rows))
