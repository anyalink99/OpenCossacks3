unit GB004CCF70;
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
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  procedure v25; virtual; abstract;
  procedure v26; virtual; abstract;
  procedure v27; virtual; abstract;
  procedure v28; virtual; abstract;
  procedure v29; virtual; abstract;
  class function V78: Boolean; virtual; abstract;
  procedure v31; virtual; abstract;
  procedure v32; virtual; abstract;
  class function V84: Boolean; virtual; abstract;
  procedure v34; virtual; abstract;
  procedure v35; virtual; abstract;
  procedure v36; virtual; abstract;
  procedure V94(P: Integer); virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004C49A8(I: Integer): TV;
  procedure sub_004CCF70(P: Integer);
end;
implementation
function TX.dep_004C49A8(I: Integer): TV; begin Result := nil; end;
procedure TX.sub_004CCF70(P: Integer);
var I: Integer; O: TV;
begin
  for I := 0 to FC - 1 do begin
    O := dep_004C49A8(I);
    if O.V84 and O.V78 then
      O.V94(P);
  end;
end;
end.
