unit GB008645E8;
interface
type
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  function V13: Integer; virtual; abstract;
end;
TX = class(TObject)
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TV;
  function sub_008645E8: Integer;
end;
implementation
function TX.dep_00863B54: Integer; begin Result := 0; end;
function TX.dep_00863AA0(I: Integer): TV; begin Result := nil; end;
function TX.sub_008645E8: Integer;
var I: Integer;
begin
  Result := 0;
  for I := dep_00863B54 - 1 downto 0 do Result := Result + dep_00863AA0(I).V13;
end;
end.
