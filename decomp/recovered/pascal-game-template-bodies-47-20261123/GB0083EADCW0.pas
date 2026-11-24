unit GB0083EADCW0;
interface
type
TV0083EADC = class;
TW0083EADC_1 = class;
TW0083EADC_2 = class;
TW0083EADC_3 = class;
TW0083EADC_4 = class;
TW0083EADC_5 = class;
TW0083EADC_6 = class;
TV0083EADC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Byte;
  Pad1: array[0..2] of Byte;
  F14: TW0083EADC_2;
  F18: Byte;
  Pad2: array[0..2] of Byte;
  F1C: TW0083EADC_3;
  F20: TW0083EADC_4;
  F24: TW0083EADC_5;
  F28: TW0083EADC_6;
  procedure dep_00839454(P0: TObject);
  procedure sub_0083EADC(A: TW0083EADC_1);
end;
TW0083EADC_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Byte;
  Pad1: array[0..2] of Byte;
  F14: Integer;
  F18: Byte;
  Pad2: array[0..2] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
end;
TW0083EADC_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW0083EADC_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW0083EADC_4 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW0083EADC_5 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW0083EADC_6 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC0083779C = class(TW0083EADC_1) end;
implementation
procedure TV0083EADC.dep_00839454(P0: TObject);
begin end;
procedure TW0083EADC_2.V0;
begin end;
procedure TW0083EADC_2.V1;
begin end;
procedure TW0083EADC_2.V2(P0: Integer);
begin end;
procedure TW0083EADC_3.V0;
begin end;
procedure TW0083EADC_3.V1;
begin end;
procedure TW0083EADC_3.V2(P0: Integer);
begin end;
procedure TW0083EADC_4.V0;
begin end;
procedure TW0083EADC_4.V1;
begin end;
procedure TW0083EADC_4.V2(P0: Integer);
begin end;
procedure TW0083EADC_5.V0;
begin end;
procedure TW0083EADC_5.V1;
begin end;
procedure TW0083EADC_5.V2(P0: Integer);
begin end;
procedure TW0083EADC_6.V0;
begin end;
procedure TW0083EADC_6.V1;
begin end;
procedure TW0083EADC_6.V2(P0: Integer);
begin end;
procedure TV0083EADC.sub_0083EADC(A: TW0083EADC_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC0083779C) then Exit;
with TW0083EADC_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14.V2(F14);
  Self.F18 := F18;
  Self.F1C.V2(F1C);
  Self.F20.V2(F20);
  Self.F24.V2(F24);
  Self.F28.V2(F28);
end;
end;
end.
