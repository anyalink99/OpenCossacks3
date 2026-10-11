unit PilotUnit11;
interface
type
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

procedure sub_008B4B60(A:PData);
function dep_008BCCE0(A:PData):Boolean;
procedure dep_008BCCEC(A:PData; Value:Boolean);
procedure dep_008B4CC4(A:PData);
implementation
function dep_008BCCE0(A:PData):Boolean;
begin Result:=False; end;

procedure dep_008BCCEC(A:PData; Value:Boolean);
begin  end;

procedure dep_008B4CC4(A:PData);
begin  end;
procedure sub_008B4B60(A:PData);
var Saved:Boolean; D:PData;
begin
if A^.P[$244 div 4]<>A^.P[$248 div 4] then begin
 Saved:=dep_008BCCE0(A); dep_008BCCEC(A,False); D:=A^.P[$244 div 4];
D^.I[16]:=A^.I[250];
D^.I[17]:=A^.I[251];
D^.I[18]:=A^.I[252];
D^.I[19]:=A^.I[253];
D^.I[20]:=A^.I[254];
D^.I[21]:=A^.I[255];
D^.I[22]:=A^.I[256];
D^.I[23]:=A^.I[257];
D^.I[14]:=A^.I[258];
D^.I[15]:=A^.I[259];
D^.I[12]:=A^.I[260];
D^.I[13]:=A^.I[261];
D:=A^.P[$290 div 4]; D^.I[10]:=A^.I[$420 div 4]; D^.I[11]:=A^.I[$424 div 4];
D:=A^.P[$294 div 4]; D^.I[10]:=A^.I[$428 div 4]; D^.I[11]:=A^.I[$42C div 4];
A^.D[125]:=0;
A^.D[126]:=0;
A^.D[127]:=0;
A^.D[128]:=0;
A^.D[129]:=0;
A^.D[130]:=0;
A^.D[132]:=0;
A^.P[$244 div 4]:=A^.P[$248 div 4]; A^.P[$290 div 4]:=A^.P[$24C div 4];
A^.P[$294 div 4]:=A^.P[$250 div 4]; dep_008B4CC4(A); dep_008BCCEC(A,Saved);
end;
end;
end.
