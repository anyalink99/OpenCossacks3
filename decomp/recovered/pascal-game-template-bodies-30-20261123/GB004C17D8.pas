unit GB004C17D8;
{$G+}
interface
uses GC004C17D8;
type
TW004C17D8_0 = class;
TW004C17D8_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..11] of Byte;
  F18: Boolean;
  procedure dep_004C11D8;
end;
TV004C17D8 = class(TObject) procedure sub_004C17D8(A: Integer; B: TW004C17D8_0); end;
implementation
procedure TW004C17D8_0.dep_004C11D8;
begin end;
procedure TV004C17D8.sub_004C17D8(A: Integer; B: TW004C17D8_0);
begin
  if B = nil then Exit;
  if not B.F18 then begin
B.dep_004C11D8;
end;
  dep_00902BF8(36160, A, 36161, B.F8);
end;
end.
