unit GB004CCFBC;
interface
type
TQ = class(TObject)
  procedure v00; virtual; abstract; procedure v04; virtual; abstract; procedure v08; virtual; abstract; procedure v0C; virtual; abstract;
  procedure v10; virtual; abstract; procedure v14; virtual; abstract; procedure v18; virtual; abstract; procedure v1C; virtual; abstract;
  procedure v20; virtual; abstract; procedure v24; virtual; abstract; procedure v28; virtual; abstract; procedure v2C; virtual; abstract;
  procedure v30; virtual; abstract; procedure v34; virtual; abstract; procedure v38; virtual; abstract; procedure v3C; virtual; abstract;
  procedure v40; virtual; abstract; procedure v44; virtual; abstract; procedure v48; virtual; abstract; procedure v4C; virtual; abstract;
  procedure v50; virtual; abstract; procedure v54; virtual; abstract; procedure v58; virtual; abstract; procedure v5C; virtual; abstract;
  procedure v60; virtual; abstract; procedure v64; virtual; abstract; procedure v68; virtual; abstract; procedure v6C; virtual; abstract;
  procedure v70; virtual; abstract; procedure v74; virtual; abstract; procedure v78; virtual; abstract;
  class function v7C: Boolean; virtual; abstract;
  procedure v80; virtual; abstract;
  class function v84: Boolean; virtual; abstract;
  procedure v88; virtual; abstract; procedure v8C; virtual; abstract; procedure v90; virtual; abstract; procedure v94; virtual; abstract;
  procedure v98(P: Pointer); virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_004C49A8(I: Integer): TQ;
  procedure sub_004CCFBC(P: Pointer);
end;
implementation
function TX.dep_004C49A8(I: Integer): TQ; begin Result := nil; end;
procedure TX.sub_004CCFBC(P: Pointer);
var I: Integer; O: TQ;
begin
  for I := 0 to FC - 1 do begin
    O := dep_004C49A8(I);
    if O.v84 and O.v7C then
      O.v98(P);
  end;
end;
end.
