unit GB004EF32C;
interface
type
TV004EF32C = class;
TW004EF32C_1 = class;
TV004EF32C = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
  F3C: AnsiString;
  Pad1: array[0..3] of Byte;
  F44: TW004EF32C_1;
  F48: Boolean;
  F49: Boolean;
  procedure dep_004EFCD4(P0: TObject);
  procedure sub_004EF32C(A: TW004EF32C_1);
end;
TW004EF32C_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  procedure dep_004F0528(P0: TObject);
  procedure dep_004F051C(P0: TObject);
end;
implementation
procedure TV004EF32C.dep_004EFCD4(P0: TObject);
begin end;
procedure TW004EF32C_1.dep_004F0528(P0: TObject);
begin end;
procedure TW004EF32C_1.dep_004F051C(P0: TObject);
begin end;
procedure TV004EF32C.sub_004EF32C(A: TW004EF32C_1);
var L0: TW004EF32C_1;
begin
  if F38 = 0 then Exit;
  if F44 = A then Exit;
  if (F44 <> nil) and (F48) then begin
F44.dep_004F0528(Self);
end;
  F44 := A;
  if (F44 <> nil) and (F48) then begin
F44.dep_004F051C(Self);
end;
  L0 := F44;
  if L0 <> nil then begin
F3C := L0.F10;
end else begin
F3C := '';
end;
  if not F49 then Exit;
  dep_004EFCD4(Self);
end;
end.
