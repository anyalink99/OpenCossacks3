unit GB007337DC;
interface
type
TV007337DC = class;
TW007337DC_1 = class;
TW007337DC_2 = class;
TV007337DC = class(TObject)
  Pad0: array[0..239] of Byte;
  FF4: TW007337DC_2;
  Pad1: array[0..31] of Byte;
  F118: TW007337DC_1;
  procedure sub_007337DC;
end;
TW007337DC_1 = class(TObject)
  procedure dep_005B4620(var P0; P1: Integer);
  procedure dep_005B3D2C;
end;
TW007337DC_2 = class(TObject)
  procedure dep_005B4948(P0: TObject);
end;
implementation
procedure TW007337DC_1.dep_005B4620(var P0; P1: Integer);
begin end;
procedure TW007337DC_1.dep_005B3D2C;
begin end;
procedure TW007337DC_2.dep_005B4948(P0: TObject);
begin end;
procedure TV007337DC.sub_007337DC;
var S0: Byte;
begin
  if F118 = nil then Exit;
  S0 := 1;
  F118.dep_005B4620(S0, 1);
  FF4.dep_005B4948(F118);
  F118.dep_005B3D2C;
  F118 := nil;
end;
end.
