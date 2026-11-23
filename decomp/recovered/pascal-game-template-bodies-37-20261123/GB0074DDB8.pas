unit GB0074DDB8;
interface
type
TW0074DDB8_0 = class;
TV0074DDB8 = class;
TW0074DDB8_2 = class;
TW0074DDB8_3 = class;
TW0074DDB8_4 = class;
TW0074DDB8_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
end;
TV0074DDB8 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW0074DDB8_2;
  Pad1: array[0..7] of Byte;
  F2C: TW0074DDB8_3;
  Pad2: array[0..23] of Byte;
  F48: TW0074DDB8_4;
  procedure sub_0074DDB8(A: TW0074DDB8_0);
end;
TW0074DDB8_2 = class(TObject)
  procedure dep_005443A4(P0: Integer);
end;
TW0074DDB8_3 = class(TObject)
  procedure dep_0085086C(P0: Integer);
end;
TW0074DDB8_4 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: TObject); virtual;
  procedure dep_0082E5DC(P0: TObject);
  procedure dep_0082E5E8(P0: TObject);
end;
implementation
procedure TW0074DDB8_2.dep_005443A4(P0: Integer);
begin end;
procedure TW0074DDB8_3.dep_0085086C(P0: Integer);
begin end;
procedure TW0074DDB8_4.V0;
begin end;
procedure TW0074DDB8_4.V1;
begin end;
procedure TW0074DDB8_4.V2(P0: TObject);
begin end;
procedure TW0074DDB8_4.dep_0082E5DC(P0: TObject);
begin end;
procedure TW0074DDB8_4.dep_0082E5E8(P0: TObject);
begin end;
procedure TV0074DDB8.sub_0074DDB8(A: TW0074DDB8_0);
begin
  if A = nil then Exit;
  F20.dep_005443A4(A.F1C);
  F2C.dep_0085086C(A.F20);
  F48.V2(A);
  F48.dep_0082E5DC(F20);
  F48.dep_0082E5E8(F2C);
end;
end.
