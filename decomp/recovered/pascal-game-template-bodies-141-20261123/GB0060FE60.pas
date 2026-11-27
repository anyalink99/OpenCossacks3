unit GB0060FE60;
// sym: TV.sub_0060FE60
// size: 73
interface
type
TV = class(TObject)
  function V00: Integer; virtual; abstract;
  function sub_0060FE60: Integer; stdcall;
end;
implementation
function TV.sub_0060FE60: Integer; stdcall;
begin
  Result := 0;
  try
    repeat
      if Self <> nil then Result := V00;
    until True;
  except
  end;
end;
end.
