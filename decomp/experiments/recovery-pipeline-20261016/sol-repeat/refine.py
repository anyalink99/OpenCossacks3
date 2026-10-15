from run import *
rows=pilot.read(OUT/'pass1-submissions.json')
failed={r['name'] for r in pilot.read(SCRATCH/'pass1/report.json')['rows'] if r['status']=='rejected'}
rows=[r for r in rows if r['name'] in failed]
def change(name,old,new):
 r=next(r for r in rows if r['name']==name)
 assert old in r['source'],name
 r['source']=r['source'].replace(old,new)
change('sub_0062183C','type TInts=', 'type TObj=packed record Pad:array[0..15] of Byte; N:Integer; Pad2:array[0..3] of Byte; V:Byte; end; PObj=^TObj; TInts=')
change('sub_0062183C','P[$18] := Char(V); PInteger(P+$10)^ := 0;','PObj(P)^.V := V; PObj(P)^.N := 0;')
change('sub_004A3858','Result := (B^[0]=A^[0]) and (B^[1]=A^[1]) and (B^[2]=A^[2]);','if (B^[0]=A^[0]) and (B^[1]=A^[1]) and (B^[2]=A^[2]) then Result:=True else Result:=False;')
change('sub_008A2E98',"Count := 0; if P=nil then begin Result:=False; Exit end; while (P^<>#0) and (P^<>#9) do begin Inc(Count); Inc(P) end; Result:=P^=#9;", "Count:=0; if P<>nil then begin while P^<>#0 do begin if P^=#9 then Break; Inc(Count); Inc(P) end; Result:=P^=#9 end else Result:=False;")
change('sub_0050FED0','N:=4; Q:=PInts(P+4); repeat Temp:=Q^[0]; Q^[0]:=Q^[1]; Q^[1]:=Temp; Inc(PChar(Q),12); Dec(N) until N=0;','Q:=PInts(P+4); for N:=3 downto 0 do begin Temp:=Q^[0]; Q^[0]:=Q^[1]; Q^[1]:=Temp; Inc(PChar(Q),12) end;')
change('sub_004E3598','Q:=P^[I]+First;', 'Q:=P^[0]+First;')
change('sub_004E3598','Inc(I) end end;', 'Inc(I); Inc(PChar(P),4) end end;')
change('sub_008A6BF4','var List,Index:Integer;', 'var Obj:PInts; List,Index:Integer;')
change('sub_008A6BF4','Result:=0; List:=P^[4];', 'Obj:=P; Result:=0; List:=Obj^[4];')
change('sub_0068AA98','Find(X^[10],Y)+1>0','Find(X^[10],Y)>-1')
change('sub_0068AA98','Find(Y^[10],X)+1>0','Find(Y^[10],X)>-1')
write_json(OUT/'pass2-submissions.json',rows)
print('refined',len(rows))
