unit GB0053D8D8a;
interface
type
TPt = record X, Y: Single; end;
TAB = record A, B: TPt; end;
TE = record W: Integer; AB: TAB; Rest: array[0..15] of Byte; end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: PEArr;
  F44: Integer;
  procedure sub_0053D8D8(C: Byte; var R1, R2: TPt);
end;
implementation
procedure TX.sub_0053D8D8(C: Byte; var R1, R2: TPt);
begin
  if C < F44 then
    with F40^[C].AB do begin R1.X := A.X; R1.Y := A.Y; R2.X := B.X; R2.Y := B.Y; end
  else begin R1.X := 0; R1.Y := 0; R2.X := 0; R2.Y := 0; end;
end;
end.
