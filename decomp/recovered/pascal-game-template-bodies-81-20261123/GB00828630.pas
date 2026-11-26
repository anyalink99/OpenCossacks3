unit GB00828630;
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
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure dep_0089E558(A: Integer);
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$174-5] of Byte;
  F174: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TV;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
  procedure sub_00828630;
end;
implementation
procedure TV.dep_0089E558(A: Integer); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
procedure TX.sub_00828630;
var I: Integer;
begin
  for I := dep_004C9D90 - 1 downto 0 do
    if dep_004C9D70(I) is TC007C3160 then
      TC007C3160(dep_004C9D70(I)).F174 := 0;
  if F190 <> nil then begin
    F190.V48;
    F190.dep_0089E558(0);
  end;
end;
end.
