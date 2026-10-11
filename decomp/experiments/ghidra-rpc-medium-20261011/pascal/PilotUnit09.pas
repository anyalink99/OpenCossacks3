unit PilotUnit09;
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

procedure sub_007D806C(A:PData; X,Y:Integer; var CardinalCount,AllCount,OutX,OutY:Integer);

implementation
procedure sub_007D806C(A:PData; X,Y:Integer; var CardinalCount,AllCount,OutX,OutY:Integer);

begin
CardinalCount:=0; AllCount:=0;
if A^.P[3]^.P[X+1]^.P[Y]^.I[7]>1 then Inc(CardinalCount) else begin OutX:=X+1; OutY:=Y; end;
if A^.P[3]^.P[X-1]^.P[Y]^.I[7]>1 then Inc(CardinalCount) else begin OutX:=X-1; OutY:=Y; end;
if A^.P[3]^.P[X]^.P[Y+1]^.I[7]>1 then Inc(CardinalCount) else begin OutX:=X; OutY:=Y+1; end;
if A^.P[3]^.P[X]^.P[Y-1]^.I[7]>1 then Inc(CardinalCount) else begin OutX:=X; OutY:=Y-1; end;
AllCount:=CardinalCount;
if A^.P[3]^.P[X+1]^.P[Y+1]^.I[7]>1 then Inc(AllCount);
if A^.P[3]^.P[X-1]^.P[Y+1]^.I[7]>1 then Inc(AllCount);
if A^.P[3]^.P[X+1]^.P[Y-1]^.I[7]>1 then Inc(AllCount);
if A^.P[3]^.P[X-1]^.P[Y-1]^.I[7]>1 then Inc(AllCount);
end;
end.
