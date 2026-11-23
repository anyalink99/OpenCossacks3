unit GB00834CE8;
interface
type
TV00834CE8 = class;
TW00834CE8_1 = class;
TV00834CE8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  procedure sub_00834CE8(A: TW00834CE8_1);
end;
TW00834CE8_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
  procedure dep_00846A88(P0: Integer);
end;
implementation
procedure TW00834CE8_1.V0;
begin end;
procedure TW00834CE8_1.V1;
begin end;
procedure TW00834CE8_1.V2;
begin end;
procedure TW00834CE8_1.V3;
begin end;
procedure TW00834CE8_1.V4(var P0; P1: Integer);
begin end;
procedure TW00834CE8_1.dep_00846A88(P0: Integer);
begin end;
procedure TV00834CE8.sub_00834CE8(A: TW00834CE8_1);
begin
  if Pointer(A) = nil then Exit;
  A.dep_00846A88(F10);
  A.V4(F14, 4);
  A.V4(F18, 4);
  A.V4(F1C, 4);
end;
end.
