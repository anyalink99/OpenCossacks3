unit GB00516F68;
interface
type
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  function V8(P: Integer): Boolean; virtual; abstract;
end;
TS = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TV;
end;
TL = class(TObject)
  function dep_005151E8: TS;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TL;
  F1C: Integer;
  function sub_00516F68: Boolean;
end;
implementation
function TL.dep_005151E8: TS; begin Result := nil; end;
function TX.sub_00516F68: Boolean;
begin
  Result := (F18.dep_005151E8 <> nil) and (F18.dep_005151E8.F14 <> nil) and F18.dep_005151E8.F14.V8(F1C);
end;
end.
