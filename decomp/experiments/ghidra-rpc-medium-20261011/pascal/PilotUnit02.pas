unit PilotUnit02;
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

procedure sub_0056A0B0(var A,B: TData);

implementation
procedure sub_0056A0B0(var A,B: TData);

begin
A.I[$AC div 4] := B.I[$AC div 4];
A.I[$B0 div 4] := B.I[$B0 div 4];
A.I[$B4 div 4] := B.I[$B4 div 4];
A.I[$B8 div 4] := B.I[$B8 div 4];
A.B[$D0] := B.B[$D0];
A.I[$BC div 4] := B.I[$BC div 4];
A.I[$C8 div 4] := B.I[$C8 div 4];
A.I[$CC div 4] := B.I[$CC div 4];
A.I[$F8 div 4] := B.I[$F8 div 4];
A.I[$C0 div 4] := B.I[$C0 div 4];
A.I[$C4 div 4] := B.I[$C4 div 4];
A.B[$128] := B.B[$128];
A.I[$12C div 4] := B.I[$12C div 4];
A.I[$130 div 4] := B.I[$130 div 4];
A.I[$134 div 4] := B.I[$134 div 4];
end;
end.
