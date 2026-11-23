unit GB008848E8;
interface
type
TV008848E8 = class;
TW008848E8_1 = class;
TW008848E8_2 = class;
TV008848E8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW008848E8_2;
  procedure sub_008848E8(A: TW008848E8_1; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
end;
TW008848E8_1 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW008848E8_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
end;
implementation
function TW008848E8_1.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV008848E8.sub_008848E8(A: TW008848E8_1; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
begin
  if F10 = nil then Exit;
  if not A.dep_0040BE30('Offset') then Exit;
  F10.F18 := S0;
  F10.F1C := S1;
  F10.F20 := S2;
end;
end.
