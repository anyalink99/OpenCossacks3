unit GB0087F0F8;
interface
type
TW0087F0F8_0 = class;
TV0087F0F8 = class;
TW0087F0F8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0087F0F8 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function sub_0087F0F8(A: TW0087F0F8_0): Integer;
end;
implementation
function TW0087F0F8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0087F0F8.sub_0087F0F8(A: TW0087F0F8_0): Integer;
begin
  if A.dep_0040BE30('TargetObject') then begin
Result := F18;
Exit;
end;
  Result := 0;
end;
end.
