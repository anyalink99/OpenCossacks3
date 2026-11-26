unit GB00573F18;
interface
type
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  function Get18(I: Integer): Integer; virtual; abstract;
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
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  function Idx54(P: Integer): Integer; virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TV;
  F28: Boolean;
  procedure dep_005741A8;
  function sub_00573F18(P: Integer): Integer;
end;
implementation
procedure TX.dep_005741A8; begin end;
function TX.sub_00573F18(P: Integer): Integer;
begin
  Self := Self; Self := Self; Self := Self;
  if P = 0 then begin
    Result := -1;
    Exit;
  end;
  if F28 then
    dep_005741A8;
  P := F24.Idx54(P);
  if P < 0 then
    Result := -1
  else
    Result := F24.Get18(P);
end;
end.
