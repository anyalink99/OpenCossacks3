unit GB0086BBE8;
interface
type
TW0086BBE8_0 = class;
TV0086BBE8 = class;
TW0086BBE8_0 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(const P0; P1: Integer); virtual;
end;
TV0086BBE8 = class(TObject)
  Pad0: array[0..387] of Byte;
  F188: Byte;
  F189: array[0..2] of Byte;
  F18C: Integer;
  F190: Integer;
  Pad1: array[0..7] of Byte;
  F19C: Integer;
  Pad2: array[0..11] of Byte;
  F1AC: Integer;
  Pad3: array[0..15] of Byte;
  F1C0: AnsiString;
  Pad4: array[0..4] of Byte;
  F1C9: array[0..2] of Byte;
  F1CC: Integer;
  Pad5: array[0..11] of Byte;
  F1DC: Integer;
  Pad6: array[0..11] of Byte;
  F1EC: Integer;
  Pad7: array[0..11] of Byte;
  F1FC: Integer;
  procedure dep_0086A4A4(P0: TObject);
  procedure sub_0086BBE8(A: TW0086BBE8_0);
end;
implementation
procedure TW0086BBE8_0.V0;
begin end;
procedure TW0086BBE8_0.V1;
begin end;
procedure TW0086BBE8_0.V2;
begin end;
procedure TW0086BBE8_0.V3;
begin end;
procedure TW0086BBE8_0.V4(const P0; P1: Integer);
begin end;
procedure TV0086BBE8.dep_0086A4A4(P0: TObject);
begin end;
procedure TV0086BBE8.sub_0086BBE8(A: TW0086BBE8_0);
var S0: Integer;
begin
  if A <> nil then begin
  dep_0086A4A4(A);
  S0 := Length(F1C0);
  A.V4(S0, 4);
  A.V4(F1C0[1], S0);
  A.V4(F188, 1);
  A.V4(F189, 1);
  A.V4(F18C, 4);
  A.V4(F190, 4);
  A.V4(F19C, 16);
  A.V4(F1AC, 16);
  A.V4(F1C9, 1);
  A.V4(F1CC, 16);
  A.V4(F1DC, 16);
  A.V4(F1EC, 16);
  A.V4(F1FC, 16);
  end;
end;
end.
