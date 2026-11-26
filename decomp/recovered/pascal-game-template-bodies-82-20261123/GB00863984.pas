unit GB00863984;
interface
type
TX = class;
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
end;
TQ = class(TObject)
  function dep_00732414(P: TX; A: Integer): Boolean;
end;
TN = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TQ;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TN;
  F50: TObject;
end;
TX = class(TObject)
  F4: Integer;
  F8: TV;
  FC: Integer;
  procedure sub_00863984;
end;
function dep_00705944: TG;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
function TQ.dep_00732414(P: TX; A: Integer): Boolean; begin Result := False; end;
function dep_00705944: TG; begin Result := nil; end;
procedure TX.sub_00863984;
var Old: TObject;
begin
  if (F8 <> nil) and dep_00705944.F4C.F6C.dep_00732414(Self, FC) then begin
    Old := dep_00705944.F50;
    dep_00705944.F50 := Self;
    F8.V2;
    dep_00705944.F50 := Old;
  end;
end;
end.
