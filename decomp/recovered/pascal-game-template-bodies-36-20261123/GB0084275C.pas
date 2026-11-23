unit GB0084275C;
interface
type
TW0084275C_0 = class;
TV0084275C = class;
TW0084275C_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(var P0; P1: Integer); virtual;
end;
TV0084275C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..11] of Byte;
  F1C: Integer;
  Pad2: array[0..11] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  procedure dep_008394B8(P0: TObject);
  procedure sub_0084275C(A: TW0084275C_0);
end;
implementation
procedure TW0084275C_0.V0;
begin end;
procedure TW0084275C_0.V1;
begin end;
procedure TW0084275C_0.V2;
begin end;
procedure TW0084275C_0.V3(var P0; P1: Integer);
begin end;
procedure TV0084275C.dep_008394B8(P0: TObject);
begin end;
procedure TV0084275C.sub_0084275C(A: TW0084275C_0);
begin
  if A = nil then Exit;
  dep_008394B8(A);
  A.V3(FC, 16);
  A.V3(F1C, 16);
  A.V3(F2C, 1);
  A.V3(F30, 4);
  A.V3(F34, 4);
  A.V3(F38, 1);
  A.V3(F3C, 4);
  A.V3(F40, 4);
  A.V3(F44, 1);
  A.V3(F48, 4);
  A.V3(F4C, 4);
end;
end.
