unit GB005303D8;
interface
type
TV = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Integer;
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
  function V44(A, B: Integer; C: Byte): TObject; virtual; abstract;
end;
TW = class(TObject)
  F4: Integer;
  F8: TW;
  FC: Integer;
end;
TX = class(TObject)
  function dep_0052F550: TV;
  function dep_0052F588: TW;
  function dep_005300B8(O: TObject; I: Integer): Boolean;
  function sub_005303D8(A, B: Integer; C: Byte): Boolean;
end;
implementation
function TX.dep_0052F550: TV; begin Result := nil; end;
function TX.dep_0052F588: TW; begin Result := nil; end;
function TX.dep_005300B8(O: TObject; I: Integer): Boolean; begin Result := False; end;
function TX.sub_005303D8(A, B: Integer; C: Byte): Boolean;
var O: TObject;
begin
  Result := False;
  if (dep_0052F550 <> nil) and (dep_0052F588.F8.FC <= 0) then begin
    O := dep_0052F550.V44(A, B, C);
    if O <> nil then
      Result := dep_005300B8(O, dep_0052F550.F44);
  end;
end;
end.
