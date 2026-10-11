unit PilotUnit13;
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

function sub_00732BDC(A,Obj:PData):Boolean;
procedure dep_008CE250(Flag:Boolean; Value:Integer);
procedure dep_00733124(A,Obj:PData);
procedure dep_005B4620(A:PData; var Value:Byte; Count:Integer);
procedure dep_007341A4(A,Stream,Obj:PData);
function dep_007B049C(A:PData):PData;
procedure dep_005B4788(A:PData; Value:Integer);
procedure dep_005B46AC(A:PData; V:Pointer; S1,S2:Single);
procedure dep_005B46E0(A:PData; V,S1,S2:Single);
procedure dep_005B46A0(A:PData; V:Pointer);
procedure dep_005B468C(A:PData; V:Single);
procedure dep_005B4568(A:PData);
procedure dep_005B4874(A:PData; Value:Byte);
procedure dep_005B4574(A:PData);
implementation
procedure dep_008CE250(Flag:Boolean; Value:Integer);
begin  end;

procedure dep_00733124(A,Obj:PData);
begin  end;

procedure dep_005B4620(A:PData; var Value:Byte; Count:Integer);
begin  end;

procedure dep_007341A4(A,Stream,Obj:PData);
begin  end;

function dep_007B049C(A:PData):PData;
begin Result:=nil; end;

procedure dep_005B4788(A:PData; Value:Integer);
begin  end;

procedure dep_005B46AC(A:PData; V:Pointer; S1,S2:Single);
begin  end;

procedure dep_005B46E0(A:PData; V,S1,S2:Single);
begin  end;

procedure dep_005B46A0(A:PData; V:Pointer);
begin  end;

procedure dep_005B468C(A:PData; V:Single);
begin  end;

procedure dep_005B4568(A:PData);
begin  end;

procedure dep_005B4874(A:PData; Value:Byte);
begin  end;

procedure dep_005B4574(A:PData);
begin  end;
function sub_00732BDC(A,Obj:PData):Boolean;
var Mode,Marker:Byte;
begin
Result:=True; Mode:=A^.B[$F1];
if (Mode<>0) and (A^.B[$130]<>0) and (A^.B[$131]<>0) then begin
 if Mode=1 then begin Result:=A^.B[$F0]=1; Exit; end;
 if Mode=3 then begin
  if A^.B[$E8]<>3 then begin Result:=True; Exit; end;
  if not (A^.B[$1C] in [2,3]) then begin Result:=A^.B[$F0]=1; Exit; end;
 end else dep_008CE250(Mode=2,0);
 if Obj^.B[$15C]<>0 then dep_00733124(A,Obj);
 Marker:=4; dep_005B4620(A^.P[$F4 div 4],Marker,1);
 dep_007341A4(A,A^.P[$F4 div 4],Obj);
 dep_005B4788(A^.P[$F4 div 4],dep_007B049C(Obj)^.I[$4C div 4]);
 if A^.I[$13C div 4]>0 then begin
  dep_005B46AC(A^.P[$F4 div 4],@Obj^.B[$64],A^.S[$140 div 4],A^.S[$144 div 4]);
  dep_005B46AC(A^.P[$F4 div 4],@Obj^.B[$70],A^.S[$140 div 4],A^.S[$144 div 4]);
  dep_005B46E0(A^.P[$F4 div 4],Obj^.S[$9C div 4],A^.S[$140 div 4],A^.S[$144 div 4]);
 end else begin
  dep_005B46A0(A^.P[$F4 div 4],@Obj^.B[$64]);
  dep_005B46A0(A^.P[$F4 div 4],@Obj^.B[$70]);
  dep_005B468C(A^.P[$F4 div 4],Obj^.S[$9C div 4]);
 end;
 dep_005B4568(A^.P[$F4 div 4]);
 dep_005B4874(A^.P[$F4 div 4],Obj^.B[$61]); dep_005B4874(A^.P[$F4 div 4],Obj^.B[$BD]);
 dep_005B4874(A^.P[$F4 div 4],Obj^.B[$A3]); dep_005B4874(A^.P[$F4 div 4],Obj^.B[$A4]);
 dep_005B4574(A^.P[$F4 div 4]);
end;
end;
end.
