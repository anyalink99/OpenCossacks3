unit GB00864C08;
interface
type
TG = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Pointer;
end;
TX = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure sub_00864C08(P: Pointer);
end;
function dep_00705944: TG;
implementation
function dep_00705944: TG; begin Result := nil; end;
procedure TX.sub_00864C08(P: Pointer);
var S: Pointer;
begin
  S := dep_00705944.F50;
  dep_00705944.F50 := P;
  V2;
  dep_00705944.F50 := S;
end;
end.
