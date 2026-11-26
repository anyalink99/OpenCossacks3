unit GB008639CC;
interface
type
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure V2; virtual; abstract;
end;
TA = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TObject;
end;
TX = class(TObject)
  F4: Integer;
  F8: TV;
  procedure sub_008639CC;
end;
function dep_00705944: TA;
implementation
function dep_00705944: TA; begin Result := nil; end;
procedure TX.sub_008639CC;
var S: TObject;
begin
  if F8 <> nil then begin
    S := dep_00705944.F50;
    dep_00705944.F50 := Self;
    F8.V2;
    dep_00705944.F50 := S;
  end;
end;
end.
