unit GB004EA19C;
//SYM TX.sub_004EA19C
interface
type
TF = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  function v14: AnsiString; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TF;
  function sub_004EA19C: AnsiString;
end;
implementation
function TX.sub_004EA19C: AnsiString;
begin
  if F28 <> nil then Result := F28.v14 else Result := '';
end;
end.
