unit PilotBody00568820;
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

procedure sub_00568820(var A:TData);

implementation
procedure sub_00568820(var A:TData);
var Negative:Integer; D:PData;
begin
if A.I[$12C div 4] <> -1 then begin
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
 Negative:=-1; A.I[$BC div 4] := Negative; with A.P[$A0 div 4]^ do
 if @A = P[$98 div 4] then I[$124 div 4] := Negative;
end;
end;
end.
