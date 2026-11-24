unit GB00877AE0;
interface
type
TV00877AE0 = class;
TW00877AE0_1 = class;
TW00877AE0_2 = class;
TW00877AE0_3 = class;
TW00877AE0_4 = class;
TV00877AE0 = class(TObject)
  Pad0: array[0..219] of Byte;
  FE0: TW00877AE0_1;
  Pad1: array[0..3] of Byte;
  FE8: TW00877AE0_4;
  Pad2: array[0..3] of Byte;
  FF0: Integer;
  procedure sub_00877AE0;
end;
TW00877AE0_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00890F2C(P0: Integer): TW00877AE0_2;
end;
TW00877AE0_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00877AE0_3;
end;
TW00877AE0_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: TObject); virtual;
end;
TW00877AE0_4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
end;
function dep_004A3830(P0: Integer; var P1): Boolean;
procedure dep_004A229C(var P0; var P1);
implementation
function TW00877AE0_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00877AE0_1.dep_00890F2C(P0: Integer): TW00877AE0_2;
begin Result := nil; end;
procedure TW00877AE0_3.V0;
begin end;
procedure TW00877AE0_3.V1;
begin end;
procedure TW00877AE0_3.V2(P0: TObject);
begin end;
function dep_004A3830(P0: Integer; var P1): Boolean;
begin Result := False; end;
procedure dep_004A229C(var P0; var P1);
begin end;
procedure TV00877AE0.sub_00877AE0;
var L0: Integer; I1: Integer;
begin
  L0 := FE0.dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_004A3830((Integer(FE0.dep_00890F2C(I1).F1C) + 24), FF0) then begin
FE0.dep_00890F2C(I1).F1C.V2(FE8);
end;
end;
  dep_004A229C(FF0, FE8.F18);
end;
end.
