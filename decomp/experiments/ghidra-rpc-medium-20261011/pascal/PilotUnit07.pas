unit PilotUnit07;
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

procedure sub_00870734(A:PData; Enabled:Byte);
function dep_008712BC(A:PData):Boolean;
procedure dep_0089E038(A,B:PData);
function dep_0089DF30(A:PData; I:Integer):PData;
procedure dep_008711D8(A,B:PData);
function dep_0089DF38(A,B:PData):Integer;
function dep_0089DD90(A,B:PData):Integer;
implementation
function dep_008712BC(A:PData):Boolean;
begin Result:=False; end;

procedure dep_0089E038(A,B:PData);
begin  end;

function dep_0089DF30(A:PData; I:Integer):PData;
begin Result:=nil; end;

procedure dep_008711D8(A,B:PData);
begin  end;

function dep_0089DF38(A,B:PData):Integer;
begin Result:=0; end;

function dep_0089DD90(A,B:PData):Integer;
begin Result:=0; end;
procedure sub_00870734(A:PData; Enabled:Byte);
var I:Integer;
begin
if Enabled=0 then begin
 if dep_008712BC(A) then dep_0089E038(A^.P[16]^.P[17],A);
 for I:=A^.P[17]^.I[3]-1 downto 0 do
  if dep_0089DF30(A^.P[17],I)^.P[16]=A then dep_008711D8(dep_0089DF30(A^.P[17],I),nil);
end else if Enabled=1 then begin
 if dep_008712BC(A) and (dep_0089DF38(A^.P[16]^.P[17],A)=-1) then dep_0089DD90(A^.P[16]^.P[17],A);
 for I:=0 to A^.P[17]^.I[3]-1 do
  if dep_0089DF30(A^.P[17],I)^.P[16]=A then dep_008711D8(dep_0089DF30(A^.P[17],I),A);
end;
end;
end.
