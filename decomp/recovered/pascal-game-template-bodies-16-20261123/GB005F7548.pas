unit GB005F7548;
interface
type
TV005F7548 = class;
TW005F7548_1 = class;
TV005F7548 = class(TObject)
  Pad0: array[0..423] of Byte;
  F1AC: Integer;
  F1B0: Integer;
  procedure dep_0086A4A4(P0: TObject);
  procedure sub_005F7548(A: TW005F7548_1);
end;
TW005F7548_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
end;
implementation
procedure TV005F7548.dep_0086A4A4(P0: TObject);
begin end;
procedure TW005F7548_1.V0;
begin end;
procedure TW005F7548_1.V1;
begin end;
procedure TW005F7548_1.V2;
begin end;
procedure TW005F7548_1.V3;
begin end;
procedure TW005F7548_1.V4(var P0; P1: Integer);
begin end;
procedure TV005F7548.sub_005F7548(A: TW005F7548_1);
begin
  if Pointer(A) = nil then Exit;
  dep_0086A4A4(A);
  A.V4(F1AC, 4);
  A.V4(F1B0, 4);
end;
end.
