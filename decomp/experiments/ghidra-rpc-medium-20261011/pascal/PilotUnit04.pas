unit PilotUnit04;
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

procedure sub_005AD678(A:PData; Kind:Integer; Unused:Pointer; High,Low:Cardinal);

implementation
procedure sub_005AD678(A:PData; Kind:Integer; Unused:Pointer; High,Low:Cardinal);

begin
case Kind of
0: begin A:=A^.P[$90 div 4]; A^.U[$A0 div 4]:=Low; A^.U[$A4 div 4]:=High; end;
1: begin A:=A^.P[$90 div 4]; A^.U[$A8 div 4]:=Low; A^.U[$AC div 4]:=High; end;
2: begin A:=A^.P[$90 div 4]; A^.U[$90 div 4]:=Low; A^.U[$94 div 4]:=High; end;
3: begin A:=A^.P[$90 div 4]; A^.U[$98 div 4]:=Low; A^.U[$9C div 4]:=High; end;
end;
end;
end.
