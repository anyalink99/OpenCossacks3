unit GB00572C7CX3;
interface
type
TV00572C7C = class;
TW00572C7C_1 = class;
TW00572C7C_2 = class;
TW00572C7C_3 = class;
TW00572C7C_4 = class;
TV00572C7C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
  F18: Integer;
  F1C: Boolean;
  Pad1: array[0..2] of Byte;
  F20: TW00572C7C_2;
  F24: TW00572C7C_3;
  F28: Boolean;
  F29: Boolean;
  Pad2: array[0..1] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: TW00572C7C_4;
  procedure dep_00425698(P0: TObject);
  procedure sub_00572C7C(A: TW00572C7C_1);
end;
TW00572C7C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
  F18: Integer;
  F1C: Boolean;
  Pad1: array[0..2] of Byte;
  F20: Integer;
  F24: Integer;
  Pad2: array[0..11] of Byte;
  F34: Integer;
end;
TW00572C7C_2 = class(TObject)
  procedure dep_00863EB8(P0: Integer);
end;
TW00572C7C_3 = class(TObject)
  procedure dep_00863EB8(P0: Integer);
end;
TW00572C7C_4 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00572628 = class(TW00572C7C_1) end;
implementation
procedure TV00572C7C.dep_00425698(P0: TObject);
begin end;
procedure TW00572C7C_2.dep_00863EB8(P0: Integer);
begin end;
procedure TW00572C7C_3.dep_00863EB8(P0: Integer);
begin end;
procedure TW00572C7C_4.V0;
begin end;
procedure TW00572C7C_4.V1;
begin end;
procedure TW00572C7C_4.V2(P0: Integer);
begin end;
procedure TV00572C7C.sub_00572C7C(A: TW00572C7C_1);
begin
  dep_00425698(A);
  if not (A is TC00572628) then Exit;
with TW00572C7C_1(A) do begin
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F1C := F1C;
  Self.F20.dep_00863EB8(F20);
  Self.F24.dep_00863EB8(F24);
  Self.F28 := False;
  Self.F29 := False;
  Self.F2C := 500;
  Self.F30 := 500;
  Self.F34.V2(F34);
  Self.FC := FC;
end;
end;
end.
