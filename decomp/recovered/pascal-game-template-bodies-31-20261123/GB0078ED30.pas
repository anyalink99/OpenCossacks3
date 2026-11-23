unit GB0078ED30;
interface
type
TW0078ED30_0 = class;
TW0078ED30_1 = class;
TW0078ED30_2 = class;
TW0078ED30_3 = class;
TW0078ED30_4 = class;
TV0078ED30 = class;
TW0078ED30_6 = class;
TW0078ED30_7 = class;
TW0078ED30_8 = class;
TW0078ED30_9 = class;
TW0078ED30_10 = class;
TW0078ED30_0 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: TW0078ED30_1;
  Pad1: array[0..199] of Byte;
  F178: Single;
end;
TW0078ED30_1 = class(TObject)
  procedure dep_007B1ED0(P0: TObject);
end;
TW0078ED30_2 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW0078ED30_7;
  F68: TW0078ED30_3;
end;
TW0078ED30_3 = class(TObject)
  Pad0: array[0..235] of Byte;
  FF0: TW0078ED30_6;
end;
TW0078ED30_4 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW0078ED30_2;
end;
TV0078ED30 = class(TObject)
  F4: TW0078ED30_4;
  Pad0: array[0..15] of Byte;
  F18: TW0078ED30_9;
  Pad1: array[0..87] of Byte;
  F74: TW0078ED30_10;
  procedure sub_0078ED30(A: TW0078ED30_0);
end;
TW0078ED30_6 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: TObject); virtual;
end;
TW0078ED30_7 = class(TObject)
  Pad0: array[0..351] of Byte;
  F164: TW0078ED30_8;
end;
TW0078ED30_8 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: TObject); virtual;
end;
TW0078ED30_9 = class(TObject)
  procedure dep_0078E14C(P0: TObject);
end;
TW0078ED30_10 = class(TObject)
  procedure dep_0089E038(P0: TObject);
end;
implementation
procedure TW0078ED30_1.dep_007B1ED0(P0: TObject);
begin end;
procedure TW0078ED30_6.V0;
begin end;
procedure TW0078ED30_6.V1;
begin end;
procedure TW0078ED30_6.V2(P0: TObject);
begin end;
procedure TW0078ED30_8.V0;
begin end;
procedure TW0078ED30_8.V1;
begin end;
procedure TW0078ED30_8.V2(P0: TObject);
begin end;
procedure TW0078ED30_9.dep_0078E14C(P0: TObject);
begin end;
procedure TW0078ED30_10.dep_0089E038(P0: TObject);
begin end;
procedure TV0078ED30.sub_0078ED30(A: TW0078ED30_0);
begin
  if A = nil then Exit;
  if A.FAC <> nil then begin
A.FAC.dep_007B1ED0(A);
end;
  if F4.F34.F68 <> nil then begin
F4.F34.F68.FF0.V2(A);
end;
  if F4.F34.F64 <> nil then begin
F4.F34.F64.F164.V2(A);
end;
  F18.dep_0078E14C(A);
  if A.F178 <= 0.0 then Exit;
  F74.dep_0089E038(A);
end;
end.
