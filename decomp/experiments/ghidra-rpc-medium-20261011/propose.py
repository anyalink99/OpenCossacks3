"""Agent-authored high-level hypotheses for all 40 frozen medium functions.

Not a universal translator. Provisional types and dependency signatures are
explicit; complete native-body matching is the sole acceptance criterion.
"""
import json
from pathlib import Path

HERE = Path(__file__).parent
TYPES = '''type
 PData = ^TData;
 TData = packed record case Integer of
  0: (I: array[0..4095] of Integer);
  1: (U: array[0..4095] of Cardinal);
  2: (B: array[0..16383] of Byte);
  3: (W: array[0..8191] of Word);
  4: (P: array[0..4095] of PData);
  5: (Q: array[0..2047] of Int64);
  6: (S: array[0..4095] of Single);
  7: (D: array[0..2047] of Double);
 end;
 TPoint = packed record X,Y: SmallInt; Cost: Integer; end; PPoint=^TPoint;
 PInt64Value=^Int64;
'''
items = []


def add(va, signature, body, locals='', deps=(), types='', note=''):
    name = 'sub_'+va
    decl = signature.replace('@',name)+';'
    dependencies, declarations, implementations = [], [], []
    for target, signature_dep, implementation in deps:
        dep_name = 'dep_'+target
        dep_decl = signature_dep.replace('@',dep_name)+';'
        declarations.append(dep_decl)
        implementations.append(dep_decl+'\nbegin '+implementation+' end;\n')
        dependencies.append(dict(name=dep_name,va=int(target,16)))
    source = ('unit PilotUnit;\ninterface\n'+TYPES+types+'\n'+decl+'\n'+
              '\n'.join(declarations)+'\nimplementation\n'+'\n'.join(implementations)+
              decl+'\n'+locals+'\nbegin\n'+body+'\nend;\nend.\n')
    items.append(dict(name=name,source=source,dependencies=dependencies,note=note))


def first_twelve():
    add('006BCF3C','function @(A,B,C,D: Cardinal; Frame: Pointer): Cardinal',
        '''PInt64Value(Integer(Frame)-8)^ := A;
PInt64Value(Integer(Frame)-8)^ := Cardinal(B + Cardinal(PInt64Value(Integer(Frame)-8)^));
PInt64Value(Integer(Frame)-8)^ := Cardinal(C + Cardinal(PInt64Value(Integer(Frame)-8)^));
PInt64Value(Integer(Frame)-8)^ := Int64(D) + Cardinal(PInt64Value(Integer(Frame)-8)^);
Result := Cardinal(PInt64Value(Integer(Frame)-8)^);''',
        note='Explicit parent frame hypothesis; native nested-function static-link ABI is not yet expressed.')
    add('0079211C','procedure @(var A: TData)',
        '''D := A.P[1];
D^.I[$E4 div 4] := A.I[2]; D^.I[$F4 div 4] := A.I[3];
D^.I[$108 div 4] := A.I[4]; D^.I[$E8 div 4] := A.I[5];
D^.I[$EC div 4] := A.I[6]; D^.I[$F0 div 4] := A.I[7];
D^.I[$F8 div 4] := A.I[8]; D^.I[$FC div 4] := A.I[9];
D^.I[$100 div 4] := A.I[10]; D^.B[$104] := A.B[$2C];
D^.B[$1A0] := A.B[$2D];''','var D: PData;')
    add('0056A0B0','procedure @(var A,B: TData)',
        '\n'.join('A.%s[%s] := B.%s[%s];' % (kind,offset,kind,offset)
            for kind,offset in [('I','$AC div 4'),('I','$B0 div 4'),('I','$B4 div 4'),
                ('I','$B8 div 4'),('B','$D0'),('I','$BC div 4'),('I','$C8 div 4'),
                ('I','$CC div 4'),('I','$F8 div 4'),('I','$C0 div 4'),('I','$C4 div 4'),
                ('B','$128'),('I','$12C div 4'),('I','$130 div 4'),('I','$134 div 4')]))
    add('005F0B34','procedure @(var A: TData)',
        '''A.P[$18 div 4] := nil; A.D[1] := 0;
A.S[$20 div 4] := 0; A.S[$24 div 4] := 0; A.S[$28 div 4] := 0;
A.S[$2C div 4] := 0; A.S[$30 div 4] := 0; A.S[$34 div 4] := 0;
A.P[$10 div 4] := nil;
A.Q[$38 div 8] := 0; A.Q[$40 div 8] := 0; A.Q[$48 div 8] := 0;
A.Q[$50 div 8] := 0; A.Q[$58 div 8] := 0;''')
    add('0085F558','function @(A,B: Integer; Unused: Pointer; Frame: Pointer): Byte',
        '''Owner := PData(PPointer(Integer(Frame)-4)^);
Points := Owner^.P[8];
X := Points^.I[A*2]; Y := Points^.I[A*2+1];
U := Points^.I[B*2]; V := Points^.I[B*2+1];
if (U=X) and (V=Y-1) then Result:=0
else if (U=X+1) and (V=Y-1) then Result:=1
else if (U=X+1) and (V=Y) then Result:=2
else if (U=X+1) and (V=Y+1) then Result:=3
else if (U=X) and (V=Y+1) then Result:=4
else if (U=X-1) and (V=Y+1) then Result:=5
else if (U=X-1) and (V=Y) then Result:=6
else if (U=X-1) and (V=Y-1) then Result:=7 else Result:=8;''',
        'var Owner,Points:PData; X,Y,U,V:Integer;',note='Explicit parent-frame approximation.')
    add('00568820','procedure @(var A:TData)',
        '''if A.I[$12C div 4] <> -1 then begin
 A.I[$BC div 4] := -1;
 if A.B[$D0]=0 then A.I[$B4 div 4] := A.I[$134 div 4]
 else A.I[$B4 div 4] := A.I[$12C div 4];
 A.I[$AC div 4] := A.I[$130 div 4]; A.I[$B0 div 4] := A.I[$134 div 4];
 A.I[$12C div 4] := -1; D := A.P[$A0 div 4];
 if @A = D^.P[$98 div 4] then begin
  D^.I[$124 div 4] := A.I[$BC div 4]; D^.I[$E4 div 4] := A.I[$AC div 4];
  D^.I[$E8 div 4] := A.I[$B0 div 4]; D^.I[$F0 div 4] := A.I[$B4 div 4];
 end;
end else begin
 A.I[$BC div 4] := -1; D := A.P[$A0 div 4];
 if @A = D^.P[$98 div 4] then D^.I[$124 div 4] := -1;
end;''','var D:PData;')
    add('00551BD8','function @(var A:TData):Integer',
        '''case A.B[$104] of
0,1: begin R:=A.I[$F0 div 4]+1; Bound:=A.I[$E8 div 4]; if R>Bound then R:=Bound; end;
2,3: begin R:=A.I[$F0 div 4]+1; Bound:=A.I[$E8 div 4]; if R>Bound then begin
 R:=R-Bound-1+A.I[$E4 div 4]; if R>Bound then R:=Bound; end; end;
4,5: begin R:=A.I[$F0 div 4]-1; Bound:=A.I[$E4 div 4]; if R<Bound then begin
 Delta:=Bound-R-1; R:=A.I[$E8 div 4]-Delta; if R<Bound then R:=Bound; end; end;
else R:=A.I[$F0 div 4]; end;
Result:=R;''','var R,Bound,Delta:Integer;')
    add('0085BC44','function @(Unused:Pointer; A,B:PPoint; X,Y:Integer):Boolean',
        '''AX:=A^.X; BX:=B^.X; AY:=A^.Y; BY:=B^.Y;
DX1:=Abs(AX-Y); DY1:=Abs(AY-X);
if DX1>DY1 then M1:=DX1 else M1:=DY1;
DX2:=Abs(BX-Y); DY2:=Abs(BY-X);
if DX2>DY2 then M2:=DX2 else M2:=DY2;
C1:=A^.Cost+M1; C2:=B^.Cost+M2;
if C2>C1 then Result:=True
else if C2=C1 then begin
 if M1<M2 then Result:=True
 else if (M1=M2) and (DX1+DY1<DX2+DY2) then Result:=True
 else Result:=False;
end else Result:=False;''',
        'var AX,BX,AY,BY,DX1,DY1,DX2,DY2,M1,M2,C1,C2:Integer;')
    add('005AD678','procedure @(A:PData; Kind:Integer; Unused:Pointer; High,Low:Cardinal)',
        '''case Kind of
0: begin A:=A^.P[$90 div 4]; A^.U[$A0 div 4]:=Low; A^.U[$A4 div 4]:=High; end;
1: begin A:=A^.P[$90 div 4]; A^.U[$A8 div 4]:=Low; A^.U[$AC div 4]:=High; end;
2: begin A:=A^.P[$90 div 4]; A^.U[$90 div 4]:=Low; A^.U[$94 div 4]:=High; end;
3: begin A:=A^.P[$90 div 4]; A^.U[$98 div 4]:=Low; A^.U[$9C div 4]:=High; end;
end;''')
    add('008B89E4','function @(X,Y:Integer; Unused:Pointer; Frame:Pointer):Boolean',
        '''Result:=True; Owner:=PData(PPointer(Integer(Frame)-4)^); Mode:=Owner^.B[$2F1];
if (Mode=0) or ((PData(Frame)^.B[8] and $10)=0) then begin
 if ((PInteger(Integer(Frame)-8)^=PInteger(Integer(Frame)-16)^) and
     (X<PInteger(Integer(Frame)-20)^)) or
    ((PInteger(Integer(Frame)-8)^=PInteger(Integer(Frame)-24)^) and
     (Y>PInteger(Integer(Frame)-28)^)) then Result:=False;
end else if Mode=2 then begin
 if ((X<PInteger(Integer(Frame)-20)^) or (Y>PInteger(Integer(Frame)-28)^)) and
    (PInteger(Integer(Frame)-28)^-PInteger(Integer(Frame)-20)^>0) then Result:=False
 else Result:=True;
end;''','var Owner:PData; Mode:Byte;',note='Explicit parent-frame approximation.')
    add('008A3388','function @(Flags:Word):Byte',
        '''R:=0; if Flags=8 then begin Result:=9; Exit; end;
if (Flags and $40)<>0 then begin
 if (Flags=$40) or (Flags=$8040) then R:=1
 else if ((Flags and 8)<>0) or ((Flags and $400)<>0) then R:=2
 else if (Flags and $10)<>0 then R:=3;
end else begin
 if (Flags=$80) or (Flags=$8080) then R:=4
 else if ((Flags and 8)<>0) or ((Flags and $400)<>0) then R:=5
 else if (Flags and $10)<>0 then R:=6
 else if (Flags and $20)<>0 then R:=7
 else if (Flags and $100)<>0 then R:=8;
end; Result:=R;''','var R:Byte;')
    add('004D5F90','function @(A:PData):Integer',
        '''if (A^.I[$4C div 4]<>0) or (A^.I[$12C div 4]<>0) then begin Result:=0; Exit; end;
if (A^.I[$28 div 4]<>3) or (A^.I[$24 div 4]<>3) or
   (A^.I[$2C div 4]<>2) or (A^.I[$78 div 4]<>3) then begin Result:=0; Exit; end;
D:=A^.P[$D8 div 4];
if (D^.I[2]<>2) or (D^.I[$5C div 4]<>1) or (D^.I[$B0 div 4]<>1) or
   (D^.I[3]>2) or (D^.I[$60 div 4]<>1) or (D^.I[$B4 div 4]<>1) then begin Result:=0; Exit; end;
D:=A^.P[$D8 div 4]; N:=A^.I[$13C div 4];
if (D^.I[$24 div 4]<>N) or (N<>D^.I[$78 div 4]) or (N<>D^.I[$CC div 4]) then begin Result:=0; Exit; end;
Result:=1;''','var D:PData; N:Integer;')


def next_eight():
    add('004E30B4','procedure @(A,InputRows,OutputRows:PData; Start,Count:Integer)',
        '''Table:=A^.P[$15C div 4]^.P[2]; Width:=A^.U[$1C div 4];
while Count>0 do begin
 Src:=InputRows^.P[0]; Inc(InputRows); Dst:=OutputRows^.P[0]^.P[Start]; Inc(Start);
 J:=0; while J<Width do begin
  Inc(J); R:=Src^.B[2]; G:=Src^.B[1]; B:=Src^.B[0]; Src:=PData(Integer(Src)+3);
  Dst^.B[0]:=Byte((Table^.I[R]+Table^.I[256+G]+Table^.I[512+B]) shr 16);
  Dst:=PData(Integer(Dst)+1);
 end; Dec(Count);
end;''','var Table,Src,Dst:PData; Width,J:Cardinal; R,G,B:Integer;')
    add('006A96BC','function @(Limit:Byte; U1,U2:Pointer; Frame:Pointer):Byte',
        '''Best:=0; BestCount:=0;
for Value:=1 to Limit do begin
 N:=0;
 for Y:=0 to PInteger(Integer(Frame)-8)^-1 do
  for X:=0 to PInteger(Integer(Frame)-12)^-1 do
   if PData(PPointer(Integer(Frame)-16)^)^.P[Y]^.B[X]=Value then Inc(N);
 if N>=BestCount then begin BestCount:=N; Best:=Value; end;
end; Result:=Best;''','var Best:Byte; BestCount,N,Value,X,Y:Integer;',note='Explicit parent-frame approximation.')
    add('004D8730','procedure @(A,InputRows:PData; Start:Integer; OutputRows:PData; Count:Integer)',
        '''Width:=A^.I[$24 div 4]; Height:=A^.U[$70 div 4];
while Count>0 do begin
 X:=0; Row:=InputRows;
 while X<Width do begin
  Src:=Row^.P[0]^.P[Start]; Dst:=PData(Integer(OutputRows^.P[0])+X); Remaining:=Height;
  while Remaining>0 do begin Dst^.B[0]:=Src^.B[0]; Src:=PData(Integer(Src)+1);
   Dst:=PData(Integer(Dst)+Width); Dec(Remaining); end;
  Inc(X); Inc(Row);
 end;
 Inc(Start); Inc(OutputRows); Dec(Count);
end;''','var Width,X:Integer; Height,Remaining:Cardinal; Row,Src,Dst:PData;')
    add('007080FC','function @(Collection:PData; First,Second:Pointer):Boolean',
        '''Result:=False;
if Collection<>nil then
 for I:=0 to dep_008959B0(Collection)-1 do
  if dep_0040BE30(First,dep_00895D5C(Collection,I)^.P[5]) and
     dep_0040BE30(Second,dep_00895D5C(Collection,I)^.P[4]) then begin Result:=True; Break; end;''',
        'var I:Integer;',deps=[
            ('008959B0','function @(A:PData):Integer','Result:=0;'),
            ('00895D5C','function @(A:PData; I:Integer):PData','Result:=nil;'),
            ('0040BE30','function @(A,B:Pointer):Boolean','Result:=False;')])
    add('0082EE04','procedure @(A:PData; X,Y,Value:Integer)',
        '''if (X>-1) and (X<A^.I[1]+1) and (Y>-1) and (Y<A^.I[2]+1) then begin
 A^.P[6]^.P[X]^.I[Y]:=Value;
 if dep_00406B7C(A^.P[7])>0 then
  A^.P[7]^.P[X div A^.I[3]]^.B[(Y div A^.I[3])*12+8]:=0;
 A^.B[$2C]:=0; A^.B[$4C]:=1; dep_0083276C(A,X,Y);
end;''',deps=[('00406B7C','function @(A:PData):Integer','Result:=0;'),
            ('0083276C','procedure @(A:PData; X,Y:Integer)','')])
    add('004E11A4','procedure @(A:PData)',
        '''dep_004E0D48(A,$EE); dep_004E0D68(A,$E);
dep_004E0D18(A,$41); dep_004E0D18(A,$64); dep_004E0D18(A,$6F);
dep_004E0D18(A,$62); dep_004E0D18(A,$65);
dep_004E0D68(A,$64); dep_004E0D68(A,0); dep_004E0D68(A,0);
case A^.I[$3C div 4] of 3:dep_004E0D18(A,1); 5:dep_004E0D18(A,2);
else dep_004E0D18(A,0); end;''',deps=[
        ('004E0D48','procedure @(A:PData; Value:Integer)',''),
        ('004E0D68','procedure @(A:PData; Value:Integer)',''),
        ('004E0D18','procedure @(A:PData; Value:Integer)','')])
    add('00870734','procedure @(A:PData; Enabled:Byte)',
        '''if Enabled=0 then begin
 if dep_008712BC(A) then dep_0089E038(A^.P[16]^.P[17],A);
 for I:=A^.P[17]^.I[3]-1 downto 0 do
  if dep_0089DF30(A^.P[17],I)^.P[16]=A then dep_008711D8(dep_0089DF30(A^.P[17],I),nil);
end else if Enabled=1 then begin
 if dep_008712BC(A) and (dep_0089DF38(A^.P[16]^.P[17],A)=-1) then dep_0089DD90(A^.P[16]^.P[17],A);
 for I:=0 to A^.P[17]^.I[3]-1 do
  if dep_0089DF30(A^.P[17],I)^.P[16]=A then dep_008711D8(dep_0089DF30(A^.P[17],I),A);
end;''','var I:Integer;',deps=[
        ('008712BC','function @(A:PData):Boolean','Result:=False;'),
        ('0089E038','procedure @(A,B:PData)',''),
        ('0089DF30','function @(A:PData; I:Integer):PData','Result:=nil;'),
        ('008711D8','procedure @(A,B:PData)',''),
        ('0089DF38','function @(A,B:PData):Integer','Result:=0;'),
        ('0089DD90','function @(A,B:PData):Integer','Result:=0;')])
    add('006B7F88','function @(StartX,StartZ,EndX,EndZ:Single; Priority,Tree:Integer):Boolean; stdcall',
        '''Root:=dep_00705944(); Pool:=Root^.P[$4C div 4]^.P[$5C div 4]^.P[1];
if dep_0050FBA0(Tree,0,dep_00406B7C(Pool^.P[$68 div 4])) then begin
 Saved:=Pool^.P[$54 div 4]^.I[5]; Pool^.P[$54 div 4]^.I[5]:=Priority;
 dep_004A2144(V1,StartX,0,StartZ); dep_004A2144(V2,EndX,0,EndZ);
 Result:=dep_0084D05C(Pool^.P[$54 div 4],Tree,V1,V2);
 Pool^.P[$54 div 4]^.I[5]:=Saved;
end else Result:=False;''','var Root,Pool:PData; Saved:Integer; V1,V2:TVector;',
        types='TVector = array[0..2] of Single;',deps=[
        ('00705944','function @:PData','Result:=nil;'),
        ('00406B7C','function @(A:PData):Integer','Result:=0;'),
        ('0050FBA0','function @(Value,Low,High:Integer):Boolean','Result:=False;'),
        ('004A2144','procedure @(var V:TVector; X,Y,Z:Single)',''),
        ('0084D05C','function @(A:PData; Tree:Integer; var V1,V2:TVector):Boolean','Result:=False;')])


def middle_seven():
    add('007D806C','procedure @(A:PData; X,Y:Integer; var CardinalCount,AllCount,OutX,OutY:Integer)',
        '''CardinalCount:=0; AllCount:=0;
if A^.P[3]^.P[X+1]^.P[Y]^.I[7]>1 then Inc(CardinalCount) else begin OutX:=X+1; OutY:=Y; end;
if A^.P[3]^.P[X-1]^.P[Y]^.I[7]>1 then Inc(CardinalCount) else begin OutX:=X-1; OutY:=Y; end;
if A^.P[3]^.P[X]^.P[Y+1]^.I[7]>1 then Inc(CardinalCount) else begin OutX:=X; OutY:=Y+1; end;
if A^.P[3]^.P[X]^.P[Y-1]^.I[7]>1 then Inc(CardinalCount) else begin OutX:=X; OutY:=Y-1; end;
AllCount:=CardinalCount;
if A^.P[3]^.P[X+1]^.P[Y+1]^.I[7]>1 then Inc(AllCount);
if A^.P[3]^.P[X-1]^.P[Y+1]^.I[7]>1 then Inc(AllCount);
if A^.P[3]^.P[X+1]^.P[Y-1]^.I[7]>1 then Inc(AllCount);
if A^.P[3]^.P[X-1]^.P[Y-1]^.I[7]>1 then Inc(AllCount);''')
    add('0085B054','procedure @(U1,U2,U3:Pointer; Frame:Pointer)',
        '''Value:=PInteger(Integer(Frame)-4)^; A:=PData(PPointer(Integer(Frame)-8)^);
if Value=-1 then begin A^.B[$81]:=1; A^.I[$84 div 4]:=Value; Exit; end
else if Value=-7 then begin A^.B[$81]:=2; A^.I[$84 div 4]:=Value; end
else if Value=-3 then begin A^.B[$81]:=0; A^.I[$84 div 4]:=Value; end
else if Value=-4 then begin A^.B[$81]:=3; A^.I[$84 div 4]:=Value; end
else if Value=-5 then begin A^.B[$81]:=4; A^.I[$84 div 4]:=Value; end
else if Value=-6 then begin A^.B[$81]:=5; A^.I[$84 div 4]:=Value; end
else if Value=-2 then begin A^.B[$80]:=0; A^.I[$84 div 4]:=Value; end;''',
        'var A:PData; Value:Integer;',note='Explicit parent-frame approximation; not native static-link convention.')
    add('004D92CC','procedure @(A,InputRows,OutputRows:PData; Count:Integer)',
        '''State:=A^.P[$1CC div 4]; Bases:=State^.P[6]; RBase:=Bases^.P[0]; GBase:=Bases^.P[1]; BBase:=Bases^.P[2];
Width:=A^.U[$70 div 4]; Line:=0;
while Line<Count do begin
 Phase:=State^.I[12]; RTable:=PData(Integer(State^.P[13])+(Phase shl 6));
 GTable:=PData(Integer(State^.P[14])+(Phase shl 6)); BTable:=PData(Integer(State^.P[15])+(Phase shl 6));
 Src:=InputRows^.P[0]; Dst:=OutputRows^.P[0]; X:=0; Remaining:=Width;
 while Remaining>0 do begin
  R:=RBase^.B[Src^.B[0]+RTable^.I[X]]; Src:=PData(Integer(Src)+1);
  G:=GBase^.B[Src^.B[0]+GTable^.I[X]]; Src:=PData(Integer(Src)+1);
  B:=BBase^.B[Src^.B[0]+BTable^.I[X]]; Src:=PData(Integer(Src)+1);
  X:=(X+1) and 15; Dst^.B[0]:=Byte(R+G+B); Dst:=PData(Integer(Dst)+1); Dec(Remaining);
 end;
 State^.I[12]:=(Phase+1) and 15; Inc(Line); Inc(InputRows); Inc(OutputRows);
end;''','var State,Bases,RBase,GBase,BBase,RTable,GTable,BTable,Src,Dst:PData; Width,Remaining:Cardinal; Line,Phase,X,R,G,B:Integer;')
    add('007C16DC','function @(A:PData):Boolean',
        '''Result:=False;
if (A^.B[$1D]=0) or (A^.B[$1D]=2) then begin
 if A^.I[6]>1 then for I:=0 to A^.I[5]-1 do
  if (A^.P[1]^.P[0]^.I[I]=0) and (A^.P[1]^.P[1]^.I[I]<>0) then begin Result:=True; Exit; end;
end else if A^.B[$1D]=3 then begin
 if A^.I[6]>2 then for I:=0 to A^.I[5]-1 do
  if (A^.P[1]^.P[0]^.I[I]=0) and (A^.P[1]^.P[2]^.I[I]<>0) then begin Result:=True; Exit; end;
end else if A^.B[$1D]=1 then begin
 for I:=0 to A^.I[5]-1 do begin
  J:=Abs(A^.I[5] div 2-I);
  if (J<A^.I[6]) and (A^.P[1]^.P[J]^.I[I]=0) and
     (A^.P[1]^.P[J+1]^.I[I]<>0) then begin Result:=True; Exit; end;
 end;
end;''','var I,J:Integer;')
    add('004D9D24','procedure @(A,Bounds:PData; Index:Integer)',
        '''Total:=0; SX:=0; SY:=0; SZ:=0; X:=Bounds^.I[0];
while X<=Bounds^.I[1] do begin Y:=Bounds^.I[2];
 while Y<=Bounds^.I[3] do begin
  Src:=PData(Integer(A^.P[$1CC div 4]^.P[6]^.P[X])+Y*64+Bounds^.I[4]*2);
  Z:=Bounds^.I[4]; while Z<=Bounds^.I[5] do begin
   Value:=Src^.W[0]; Src:=PData(Integer(Src)+2);
   if Value<>0 then begin Total:=Total+Value; SX:=SX+(X*8+4)*Value;
    SY:=SY+(Y*4+2)*Value; SZ:=SZ+(Z*8+4)*Value; end;
   Inc(Z);
  end; Inc(Y);
 end; Inc(X);
end;
Half:=Total shr 1; Output:=A^.P[$88 div 4];
Output^.P[0]^.B[Index]:=Byte((Half+SX) div Total);
Output^.P[1]^.B[Index]:=Byte((Half+SY) div Total);
Output^.P[2]^.B[Index]:=Byte((Half+SZ) div Total);''',
        'var X,Y,Z,Value,Total,SX,SY,SZ,Half:Integer; Src,Output:PData;')
    add('004E2FAC','procedure @(A,InputRows,OutputRows:PData; Start,Count:Integer)',
        '''Table:=A^.P[$15C div 4]^.P[2]; Width:=A^.U[$1C div 4];
while Count>0 do begin
 Src:=InputRows^.P[0]; Inc(InputRows);
 D1:=OutputRows^.P[0]^.P[Start]; D2:=OutputRows^.P[1]^.P[Start]; D3:=OutputRows^.P[2]^.P[Start]; Inc(Start);
 X:=0; while X<Width do begin
  R:=Src^.B[2]; G:=Src^.B[1]; B:=Src^.B[0]; Src:=PData(Integer(Src)+3);
  D1^.B[0]:=Byte((Table^.I[R]+Table^.I[256+G]+Table^.I[512+B]) shr 16);
  D2^.B[0]:=Byte((Table^.I[768+R]+Table^.I[1024+G]+Table^.I[1280+B]) shr 16);
  D3^.B[0]:=Byte((Table^.I[1280+R]+Table^.I[1536+G]+Table^.I[1792+B]) shr 16);
  Inc(X); D3:=PData(Integer(D3)+1); D2:=PData(Integer(D2)+1); D1:=PData(Integer(D1)+1);
 end; Dec(Count);
end;''','var Table,Src,D1,D2,D3:PData; Width,X:Cardinal; R,G,B:Integer;')
    add('004DAB28','procedure @(A:PData)',
        '''State:=A^.P[$1A8 div 4]; Channels:=A^.I[$13C div 4]; Channel:=A^.P[$D8 div 4];
Plane:=PData(Integer(State)+8); Row:=0;
while Row<A^.I[$24 div 4] do begin
 Width:=(Channel^.I[3]*Channel^.I[9]) div A^.I[$13C div 4];
 D1:=State^.P[14]^.P[Row]; D2:=State^.P[15]^.P[Row]; Src:=Plane^.P[0];
 P1:=D1; P2:=D2; PS:=Src; I:=0;
 while I<(Channels+2)*Width do begin Value:=PS^.I[0]; P2^.I[0]:=Value; P1^.I[0]:=Value;
  Inc(I); Inc(P1); Inc(P2); Inc(PS); end;
 I:=0; while I<Width*2 do begin
  D2^.I[(Channels-2)*Width+I]:=Src^.I[Channels*Width+I];
  D2^.I[Channels*Width+I]:=Src^.I[(Channels-2)*Width+I]; Inc(I);
 end;
 I:=0; while I<Width do begin D1^.I[I-Width]:=D1^.I[0]; Inc(I); end;
 Inc(Plane); Inc(Row); Channel:=PData(Integer(Channel)+$54);
end;''','var State,Channel,Plane,D1,D2,Src,P1,P2,PS:PData; Channels,Row,Width,I,Value:Integer;')


def next_six():
    add('007468C4','procedure @(A,Node:PData; Value:Integer)',
        '''if Node^.B[$30]=0 then begin
 Left:=Node; dep_0074A444(A^.P[11],Left^.I[3]); dep_007456E4(A,Left,Value);
 Left:=Node^.P[16]; Right:=Node^.P[17];
 while ((Left<>nil) and (Left^.B[$30]=0)) or ((Right<>nil) and (Right^.B[$30]=0)) do begin
  if (Left<>nil) and (Left^.B[$30]=0) then begin
   dep_0074A444(A^.P[11],Left^.I[3]); dep_007456E4(A,Left,Value); Left:=Left^.P[16]; end;
  if (Right<>nil) and (Right^.B[$30]=0) then begin
   dep_0074A444(A^.P[11],Right^.I[3]); dep_007456E4(A,Right,Value); Right:=Right^.P[17]; end;
 end;
end;''','var Left,Right:PData;',deps=[
        ('0074A444','procedure @(A:PData; Value:Integer)',''),
        ('007456E4','procedure @(A:PData; var Node:PData; Value:Integer)','')])
    add('0081BF4C','procedure @(A:PData)',
        '''A^.B[$A0]:=0; A^.I[$B4 div 4]:=1024; A^.I[$B8 div 4]:=1024;
A^.B[$C8]:=0; A^.B[$BC]:=0; A^.B[$BD]:=0; A^.B[$BE]:=0;
A^.B[$BF]:=0; A^.B[$C0]:=0; A^.B[$C1]:=0;
A^.P[$A4 div 4]:=nil; A^.P[$B0 div 4]:=nil;
A^.S[$CC div 4]:=10; A^.S[$D0 div 4]:=2; A^.S[$F0 div 4]:=100;
dep_0081B924(A,10); dep_0081B940(A,10); dep_0081B964(A,0);
A^.B[$18C]:=1; A^.S[$1A8 div 4]:=1; A^.P[$1AC div 4]:=nil;
A^.P[$A8 div 4]:=nil; A^.B[$AC]:=0;''',deps=[
        ('0081B924','procedure @(A:PData; Value:Integer)',''),
        ('0081B940','procedure @(A:PData; Value:Integer)',''),
        ('0081B964','procedure @(A:PData; Value:Single)','')])
    body='if B<>nil then begin\n'
    for offset in [12,16,20]: body+=' dep_00405454(A^.P[%d],B^.P[%d]);\n'%(offset//4,offset//4)
    for offset in [24,25]: body+=' A^.B[%d]:=B^.B[%d];\n'%(offset,offset)
    for offset in [28,32,36,40]: body+=' dep_00405454(A^.P[%d],B^.P[%d]);\n'%(offset//4,offset//4)
    body+=' A^.I[11]:=B^.I[11];\n'
    for offset in [48,52,56]: body+=' dep_00405454(A^.P[%d],B^.P[%d]);\n'%(offset//4,offset//4)
    body+=' dep_005E1808(A^.P[2],B^.P[2]); dep_00405454(A^.P[15],B^.P[15]);\n'
    for offset in [64,65,66,67]: body+=' A^.B[%d]:=B^.B[%d];\n'%(offset,offset)
    body+=' dep_00895878(A^.P[17]); dep_00898270(A^.P[17],B^.P[17],True);\nend;'
    add('005E1CE0','procedure @(A,B:PData)',body,deps=[
        ('00405454','procedure @(var Dest:PData; Src:PData)',''),
        ('005E1808','procedure @(A,B:PData)',''),
        ('00895878','procedure @(A:PData)',''),
        ('00898270','procedure @(A,B:PData; Enabled:Boolean)','')])
    add('004D6E60','function @(A,Outputs:PData):Integer',
        '''State:=A^.P[$1BC div 4]; Mask:=1 shl A^.I[$19C div 4];
if (A^.I[$114 div 4]<>0) and (State^.I[10]=0) and (dep_004D6924(A)=0) then begin Result:=0; Exit; end;
Bits.Cursor1:=A^.P[6]^.I[0]; Bits.Cursor2:=A^.P[6]^.I[1];
Bits.Data:=State^.I[3]; Bits.Remaining:=State^.I[4];
I:=0; while I<A^.I[$164 div 4] do begin
 Dest:=Outputs^.P[0];
 if Bits.Remaining<1 then if dep_004D782C(Bits,Bits.Data,Bits.Remaining,1)=0 then begin Result:=0; Exit; end;
 Dec(Bits.Remaining); if ((Bits.Data shr Bits.Remaining) and 1)<>0 then Dest^.W[0]:=Dest^.W[0] or Word(Mask);
 Inc(I); Inc(Outputs);
end;
A^.P[6]^.I[0]:=Bits.Cursor1; A^.P[6]^.I[1]:=Bits.Cursor2;
State^.I[3]:=Bits.Data; State^.I[4]:=Bits.Remaining; Dec(State^.I[10]); Result:=1;''',
        'var State,Dest:PData; Mask,I:Integer; Bits:TBitState;',
        types='TBitState = record Cursor1,Cursor2,Data,Remaining:Integer; end;',deps=[
            ('004D6924','function @(A:PData):Integer','Result:=0;'),
            ('004D782C','function @(var State:TBitState; Data,Remaining,Count:Integer):Integer','Result:=0;')])
    add('007D77BC','procedure @(A:PData; X,Y,Value:Integer)',
        '''GX:=X div A^.I[7]; GY:=Y div A^.I[7];
if A^.B[$65]<>0 then dep_007D9694(A,X,Y,Value);
A^.P[3]^.P[X]^.P[Y]^.I[7]:=Value;
if Value=1 then begin
 A^.P[4]^.P[X]^.I[Y*3+1]:=$7FFF;
 A^.P[8]^.P[GX]^.B[GY*2+1]:=dep_007D7710(A,GX,GY);
end else if Value>1 then A^.P[8]^.P[GX]^.B[GY*2+1]:=1
else if A^.P[8]^.P[GX]^.B[GY*2+1]<>0 then
 A^.P[8]^.P[GX]^.B[GY*2+1]:=dep_007D7710(A,GX,GY);''','var GX,GY:Integer;',deps=[
        ('007D9694','procedure @(A:PData; X,Y,Value:Integer)',''),
        ('007D7710','function @(A:PData; X,Y:Integer):Byte','Result:=0;')])
    def quadrant(base):
        return ('''if ((A^.B[$259] and 1)<>0) and ((A^.B[$259] and 2)<>0) then Result:=A^.I[%d]
else if (A^.B[$259] and 1)<>0 then Result:=A^.I[%d]
else if (A^.B[$259] and 2)<>0 then Result:=A^.I[%d]
else Result:=A^.I[%d];''' % ((base+12)//4,(base+4)//4,(base+8)//4,base//4))
    add('005D0160','function @(A:PData):Cardinal',
        'if A^.B[$258]=1 then begin\n'+
        'if ((A^.B[$259] and 4)<>0) and ((A^.B[$259] and 8)<>0) then begin\n'+quadrant(0x8c)+'\nend\n'+
        'else if (A^.B[$259] and 4)<>0 then begin\n'+quadrant(0x6c)+'\nend\n'+
        'else if (A^.B[$259] and 8)<>0 then begin\n'+quadrant(0x7c)+'\nend\n'+
        'else begin\n'+quadrant(0x5c)+'\nend;\nend else begin\n'+quadrant(0x4c)+'\nend;')


def last_seven():
    body='''Result:=False; Height:=A^.I[$44 div 4]; Width:=A^.I[$40 div 4]; Middle:=Width div 2;
if Middle>=0 then begin
case A^.B[$1D] of
'''
    for label,minimum,tail in [('0,2',1,1),('3',2,2),('1',1,1)]:
        body+=f'''{label}: begin
 for Y:=0 to Height do for X:=Middle downto {minimum} do
  if (A^.P[1]^.P[Y]^.I[X]=0) and (A^.P[1]^.P[Y]^.I[X-1]<>0) then begin Result:=True; Exit; end;
 for Y:=0 to Height do for X:=Middle to Width-{tail} do
  if (A^.P[1]^.P[Y]^.I[X]=0) and (A^.P[1]^.P[Y]^.I[X+1]<>0) then begin Result:=True; Exit; end;
end;
'''
    body+='end; end;'
    add('007C17B4','function @(A:PData):Boolean',body,'var Height,Width,Middle,X,Y:Integer;')
    add('004DA140','procedure @(A:PData; R,G:Integer; B,Count:Integer; Candidates,Output:PData)',
        '''for I:=0 to 127 do Best[I]:=MaxInt;
C:=0; while C<Count do begin
 Index:=Candidates^.B[C]; Palette:=A^.P[$88 div 4];
 DR:=R-Palette^.P[0]^.B[Index]; DG:=(G-Palette^.P[1]^.B[Index])*3;
 DB:=(B-Palette^.P[2]^.B[Index])*2; Base:=DR*DR+DG*DG+DB*DB;
 RStep:=DR*16+64; GStep:=DG*24+144; BStep:=DB*32+256; Slot:=0;
 for RX:=3 downto 0 do begin
  RowBase:=Base; RowStep:=GStep;
  for GY:=7 downto 0 do begin
   Value:=RowBase; Step:=BStep;
   for BZ:=3 downto 0 do begin
    if Value<Best[Slot] then begin Best[Slot]:=Value; Output^.B[Slot]:=Index; end;
    Value:=Value+Step; Step:=Step+512; Inc(Slot);
   end;
   RowBase:=RowBase+RowStep; RowStep:=RowStep+288;
  end;
  Base:=Base+RStep; RStep:=RStep+128;
 end; Inc(C);
end;''','var Best:array[0..127] of Integer; I,C,Index,DR,DG,DB,Base,RStep,GStep,BStep,Slot,RX,GY,BZ,RowBase,RowStep,Value,Step:Integer; Palette:PData;')
    body='''if A^.P[$244 div 4]<>A^.P[$248 div 4] then begin
 Saved:=dep_008BCCE0(A); dep_008BCCEC(A,0); D:=A^.P[$244 div 4];
'''
    for dest,src in [(0x40,0x3e8),(0x44,0x3ec),(0x48,0x3f0),(0x4c,0x3f4),(0x50,0x3f8),(0x54,0x3fc),
                     (0x58,0x400),(0x5c,0x404),(0x38,0x408),(0x3c,0x40c),(0x30,0x410),(0x34,0x414)]:
        body+='D^.I[%d]:=A^.I[%d];\n'%(dest//4,src//4)
    body+='D:=A^.P[$290 div 4]; D^.I[10]:=A^.I[$420 div 4]; D^.I[11]:=A^.I[$424 div 4];\n'
    body+='D:=A^.P[$294 div 4]; D^.I[10]:=A^.I[$428 div 4]; D^.I[11]:=A^.I[$42C div 4];\n'
    for offset in [0x3e8,0x3f0,0x3f8,0x400,0x408,0x410,0x420]: body+='A^.Q[%d]:=0;\n'%(offset//8)
    body+='''A^.P[$244 div 4]:=A^.P[$248 div 4]; A^.P[$290 div 4]:=A^.P[$24C div 4];
A^.P[$294 div 4]:=A^.P[$250 div 4]; dep_008B4CC4(A); dep_008BCCEC(A,Saved);
end;'''
    add('008B4B60','procedure @(A:PData)',body,'var Saved:Integer; D:PData;',deps=[
        ('008BCCE0','function @(A:PData):Integer','Result:=0;'),
        ('008BCCEC','procedure @(A:PData; Value:Integer)',''),
        ('008B4CC4','procedure @(A:PData)','')])
    body='if A^.P[2]^.B[$70]=2 then begin\n'
    for normal in [True,False]:
        for offset,tx,ty in [(0xc0,2,3),(0xd0,0,3),(0xe0,0,1),(0xf0,2,1)]:
            body+='dep_004A2968(Transform,PVector4(Integer(A)+%d)^,V,Scale);\n'%offset
            body+='dep_004AFDFC(Rect^.S[%d],Rect^.S[%d]);\n'%(tx,ty)
            if normal: body+='dep_004AFD94(Pointer(Integer(A)+$100));\n'
            body+='dep_004AFE9C(@V);\n'
        body+= 'end else begin\n' if normal else 'end;'
    add('0055CBD0','procedure @(A,Rect,Transform:PData; Scale:Single)',body,'var V:TVector4;',
        types='TVector4=array[0..3] of Single; PVector4=^TVector4;',deps=[
        ('004A2968','procedure @(A:PData; var Input,Output:TVector4; Scale:Single)',''),
        ('004AFDFC','procedure @(X,Y:Single); stdcall',''),
        ('004AFD94','procedure @(V:Pointer); stdcall',''),
        ('004AFE9C','procedure @(V:Pointer); stdcall','')])
    add('00732BDC','function @(A,Obj:PData):Boolean',
        '''Result:=True; Mode:=A^.B[$F1];
if (Mode<>0) and (A^.B[$130]<>0) and (A^.B[$131]<>0) then begin
 if Mode=1 then begin Result:=A^.B[$F0]=1; Exit; end;
 if Mode=3 then begin
  if A^.B[$E8]<>3 then Exit;
  if not (A^.B[$1C] in [2,3]) then begin Result:=A^.B[$F0]=1; Exit; end;
 end else dep_008CE250(Mode=2,0);
 if Obj^.B[$15C]<>0 then dep_00733124(A,Obj);
 Marker:=4; dep_005B4620(A^.P[$F4 div 4],Marker,1);
 dep_007341A4(A,A^.P[$F4 div 4],Obj);
 dep_005B4788(A^.P[$F4 div 4],dep_007B049C(Obj)^.I[$4C div 4]);
 if A^.I[$13C div 4]>0 then begin
  dep_005B46AC(A^.P[$F4 div 4],Pointer(Integer(Obj)+$64),A^.S[$140 div 4],A^.S[$144 div 4]);
  dep_005B46AC(A^.P[$F4 div 4],Pointer(Integer(Obj)+$70),A^.S[$140 div 4],A^.S[$144 div 4]);
  dep_005B46E0(A^.P[$F4 div 4],Obj^.S[$9C div 4],A^.S[$140 div 4],A^.S[$144 div 4]);
 end else begin
  dep_005B46A0(A^.P[$F4 div 4],Pointer(Integer(Obj)+$64));
  dep_005B46A0(A^.P[$F4 div 4],Pointer(Integer(Obj)+$70));
  dep_005B468C(A^.P[$F4 div 4],Obj^.S[$9C div 4]);
 end;
 dep_005B4568(A^.P[$F4 div 4]);
 dep_005B4874(A^.P[$F4 div 4],Obj^.B[$61]); dep_005B4874(A^.P[$F4 div 4],Obj^.B[$BD]);
 dep_005B4874(A^.P[$F4 div 4],Obj^.B[$A3]); dep_005B4874(A^.P[$F4 div 4],Obj^.B[$A4]);
 dep_005B4574(A^.P[$F4 div 4]);
end;''','var Mode,Marker:Byte;',deps=[
        ('008CE250','procedure @(Flag:Boolean; Value:Integer)',''),
        ('00733124','procedure @(A,Obj:PData)',''),
        ('005B4620','procedure @(A:PData; var Value:Byte; Count:Integer)',''),
        ('007341A4','procedure @(A,Stream,Obj:PData)',''),
        ('007B049C','function @(A:PData):PData','Result:=nil;'),
        ('005B4788','procedure @(A:PData; Value:Integer)',''),
        ('005B46AC','procedure @(A:PData; V:Pointer; S1,S2:Single)',''),
        ('005B46E0','procedure @(A:PData; V,S1,S2:Single)',''),
        ('005B46A0','procedure @(A:PData; V:Pointer)',''),
        ('005B468C','procedure @(A:PData; V:Single)',''),
        ('005B4568','procedure @(A:PData)',''),
        ('005B4874','procedure @(A:PData; Value:Byte)',''),
        ('005B4574','procedure @(A:PData)','')])
    body=''
    for x,y,z,d in [(0x34,0x54,0x14,0x64),(0x34,0x44,0x14,0x70),(0x34,0x44,4,0x7c),(0x34,0x54,4,0x88),
                     (0x24,0x54,0x14,0x94),(0x24,0x44,0x14,0xa0),(0x24,0x44,4,0xac),(0x24,0x54,4,0xb8)]:
        body+='dep_004A7890(Pointer(Integer(A)+%d),Pointer(Integer(A)+%d),Pointer(Integer(A)+%d),Pointer(Integer(A)+%d));\n'%(x,y,z,d)
    body+='D:=PData(Integer(A)+$C4);\n'
    for n,offset in enumerate([0x94,0x64,0x88,0xb8,0xa0,0x70,0x7c,0xac]):
        for k in range(3):body+='D^.I[%d]:=A^.I[%d];\n'%(n*3+k,offset//4+k)
    body+='''I:=0; repeat
 dep_004A2504(Pointer(Integer(D)+48+I*12),Pointer(Integer(D)+I*12),Temp,A^.S[$130 div 4]);
 dep_004A368C(Temp,Scaled); dep_004A2338(Pointer(Integer(D)+I*12),Scaled,Temp);
 D^.I[12+I*3]:=Temp[0]; D^.I[13+I*3]:=Temp[1]; D^.I[14+I*3]:=Temp[2];
 Inc(I); until I=4;'''
    add('0082AD50','procedure @(A:PData)',body,'var D:PData; I:Integer; Temp,Scaled:TVector;',
        types='TVector=array[0..2] of Cardinal;',deps=[
        ('004A7890','procedure @(A,B,C,D:Pointer)',''),
        ('004A2504','procedure @(A,B:Pointer; var OutV:TVector; Scale:Single)',''),
        ('004A368C','procedure @(var InV,OutV:TVector)',''),
        ('004A2338','procedure @(A:Pointer; var B,OutV:TVector)','')])
    add('006489A8','procedure @(EndX,EndY,EndZ:Single); stdcall',
        '''if dep_00705D48(dep_00705944()) then begin
 Value:=dep_0078E2D4(dep_00705D38(dep_00705944())^.P[$A8 div 4]);
 dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]^.I[1]:=Value;
 Value:=dep_0078E2D4(dep_00705D38(dep_00705944())^.P[$A8 div 4]);
 dep_0084DBF4(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]^.P[2],Value);
 Obj:=dep_00705D38(dep_00705944());
 dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]^.P[2]^.P[4]:=Obj;
 Count:=dep_007D1E20(dep_00705D38(dep_00705944())^.P[$CC div 4]);
 if Count>0 then begin
  Node:=dep_007D5A2C(dep_00705D38(dep_00705944())^.P[$CC div 4],Count-1);
  V[0]:=Node^.U[1]; V[1]:=Node^.U[2]; V[2]:=Node^.U[3];
 end else dep_00890D28(dep_00705D38(dep_00705944())^.P[$44 div 4],V);
 V[1]:=0;
 dep_007D9374(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[1],V,Point);
 Node:=dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]; Node^.I[4]:=Point[0]; Node^.I[5]:=Point[1];
 dep_004A2188(V,EndX,0,EndZ);
 dep_007D9374(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[1],V,Point);
 Node:=dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]; Node^.I[6]:=Point[0]; Node^.I[7]:=Point[1];
 if dep_0085DDF0(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]) then
  dep_0085F618(dep_00705D38(dep_00705944())^.P[$D0 div 4]^.P[3]);
end;''','var Value,Count:Integer; Obj,Node:PData; V:TVector; Point:TGridPoint;',
        types='TVector=array[0..2] of Cardinal; TGridPoint=array[0..1] of Integer;',deps=[
        ('00705944','function @:PData','Result:=nil;'),
        ('00705D48','function @(A:PData):Boolean','Result:=False;'),
        ('00705D38','function @(A:PData):PData','Result:=nil;'),
        ('0078E2D4','function @(A:PData):Integer','Result:=0;'),
        ('0084DBF4','procedure @(A:PData; Value:Integer)',''),
        ('007D1E20','function @(A:PData):Integer','Result:=0;'),
        ('007D5A2C','function @(A:PData; Index:Integer):PData','Result:=nil;'),
        ('00890D28','procedure @(A:PData; var V:TVector)',''),
        ('007D9374','procedure @(A:PData; var V:TVector; var Point:TGridPoint)',''),
        ('004A2188','procedure @(var V:TVector; X,Y,Z:Single)',''),
        ('0085DDF0','function @(A:PData):Boolean','Result:=False;'),
        ('0085F618','procedure @(A:PData)','')])


if __name__ == '__main__':
    first_twelve()
    next_eight()
    middle_seven()
    next_six()
    last_seven()
    path=HERE/'round1-submissions.json'
    if path.exists(): raise SystemExit('Never overwrite recorded submissions')
    path.write_text(json.dumps(items,indent=2)+'\n',encoding='utf-8')
