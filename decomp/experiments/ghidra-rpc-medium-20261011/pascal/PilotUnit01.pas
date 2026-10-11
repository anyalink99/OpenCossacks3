unit PilotUnit01;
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

procedure sub_0079211C(var A: TData);

implementation
procedure sub_0079211C(var A: TData);
var D: PData;
begin
D := A.P[1];
D^.I[$E4 div 4] := A.I[2]; D^.I[$F4 div 4] := A.I[3];
D^.I[$108 div 4] := A.I[4]; D^.I[$E8 div 4] := A.I[5];
D^.I[$EC div 4] := A.I[6]; D^.I[$F0 div 4] := A.I[7];
D^.I[$F8 div 4] := A.I[8]; D^.I[$FC div 4] := A.I[9];
D^.I[$100 div 4] := A.I[10]; D^.B[$104] := A.B[$2C];
D^.B[$1A0] := A.B[$2D];
end;
end.
