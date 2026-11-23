unit GB00620A60;
interface
type
TW00620A60_0 = class;
TV00620A60 = class;
TW00620A60_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00620A60 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  Pad1: array[0..7] of Byte;
  F24: Integer;
  function sub_00620A60(A: TW00620A60_0): Integer;
end;
implementation
function TW00620A60_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00620A60.sub_00620A60(A: TW00620A60_0): Integer;
begin
  if A.dep_0040BE30('VSpeedSign') then begin
Result := F18;
Exit;
end;
  if A.dep_0040BE30('HSign') then begin
Result := F24;
end else begin
Result := 0;
end;
end;
end.
