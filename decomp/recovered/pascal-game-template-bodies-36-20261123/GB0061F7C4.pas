unit GB0061F7C4;
interface
type
TW0061F7C4_0 = class;
TV0061F7C4 = class;
TW0061F7C4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061F7C4 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Integer;
  function sub_0061F7C4(A: TW0061F7C4_0): Integer;
end;
implementation
function TW0061F7C4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0061F7C4.sub_0061F7C4(A: TW0061F7C4_0): Integer;
begin
  if A.dep_0040BE30('SpeedDir') then begin
Result := F50;
Exit;
end;
  Result := 0;
end;
end.
