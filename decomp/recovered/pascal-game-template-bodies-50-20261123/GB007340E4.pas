unit GB007340E4;
interface
type
TV007340E4 = class;
TW007340E4_1 = class;
TV007340E4 = class(TObject)
  Pad0: array[0..275] of Byte;
  F118: TW007340E4_1;
  Pad1: array[0..31] of Byte;
  F13C: Integer;
  procedure sub_007340E4(A: Integer);
end;
TW007340E4_1 = class(TObject)
  procedure dep_005B4620(var P0; P1: Integer);
  procedure dep_005B4838(P0: Integer);
  procedure dep_005B479C(P0: Integer);
end;
implementation
procedure TW007340E4_1.dep_005B4620(var P0; P1: Integer);
begin end;
procedure TW007340E4_1.dep_005B4838(P0: Integer);
begin end;
procedure TW007340E4_1.dep_005B479C(P0: Integer);
begin end;
procedure TV007340E4.sub_007340E4(A: Integer);
var S0: Byte;
begin
  if F118 = nil then Exit;
  S0 := 1;
  F118.dep_005B4620(S0, 1);
  if F13C > 0 then begin
F118.dep_005B4838(A);
end else begin
F118.dep_005B479C(A);
end;
end;
end.
