unit GB004F7AD4;
interface
type
TV004F7AD4 = class;
TW004F7AD4_1 = class;
TV004F7AD4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW004F7AD4_1;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(P0: Integer); virtual;
  constructor Create(A: TW004F7AD4_1);
end;
TW004F7AD4_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
implementation
procedure TV004F7AD4.V0;
begin end;
procedure TV004F7AD4.V1;
begin end;
procedure TV004F7AD4.V2;
begin end;
procedure TV004F7AD4.V3(P0: Integer);
begin end;
procedure TW004F7AD4_1.dep_0089DD90(P0: TObject);
begin end;
constructor TV004F7AD4.Create(A: TW004F7AD4_1);
begin
  F8 := A;
  if Pointer(A) <> nil then begin
A.dep_0089DD90(Self);
end;
  V3(0);
end;
end.
