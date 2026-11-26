unit GB008638E0;
interface
type
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure V2; virtual; abstract;
end;
TX = class;
TM = class(TObject)
  function dep_00732414(X: TX; I: Integer): Boolean;
end;
TN = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TM;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TN;
  F50: TX;
end;
TX = class(TObject)
  function dep_00863C3C: Integer;
  function dep_00863AA0(I: Integer): TV;
  procedure sub_008638E0;
end;
function dep_00705944: TG;
implementation
function TM.dep_00732414(X: TX; I: Integer): Boolean; begin Result := False; end;
function TX.dep_00863C3C: Integer; begin Result := 0; end;
function TX.dep_00863AA0(I: Integer): TV; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
procedure TX.sub_008638E0;
var I: Integer; Save: TX;
begin
  I := dep_00863C3C;
  if (I >= 0) and dep_00705944.F4C.F6C.dep_00732414(Self, I) then begin
    Save := dep_00705944.F50;
    dep_00705944.F50 := Self;
    dep_00863AA0(I).V2;
    dep_00705944.F50 := Save;
  end;
end;
end.
