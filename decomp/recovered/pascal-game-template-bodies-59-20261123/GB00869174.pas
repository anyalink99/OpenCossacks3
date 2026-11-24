unit GB00869174;
interface
type
TV00869174 = class;
TV00869174 = class(TObject)
  Pad0: array[0..215] of Byte;
  FDC: Single;
  procedure sub_00869174(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00869174.sub_00869174(A: Integer; B: Integer; S0: Single);
begin
  if S0 < 0.0 then begin
FDC := 0.0;
end else begin
if S0 > 1.0 then begin
FDC := 1.0;
end else begin
FDC := S0;
end;
end;
end;
end.
