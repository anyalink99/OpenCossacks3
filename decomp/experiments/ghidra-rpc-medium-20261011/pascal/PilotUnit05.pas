unit PilotUnit05;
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

function sub_008A3388(Flags:Word):Byte;

implementation
function sub_008A3388(Flags:Word):Byte;
var R:Byte;
begin
R:=0; if Flags=8 then begin R:=9; Result:=R; Exit; end;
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
end; Result:=R;
end;
end.
