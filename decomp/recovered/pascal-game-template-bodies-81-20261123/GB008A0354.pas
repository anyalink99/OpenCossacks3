unit GB008A0354;
interface
type
TS = class(TObject)
  procedure dep_0089DD90(O: TObject);
end;
TD = class(TS)
  constructor dep_0051FCFC(A: Pointer; B: Integer);
end;
TDC = class of TD;
TP = class(TObject)
  constructor Create(AOwner: TObject);
end;
TX = class(TP)
  Pad: array[0..$304-4-1] of Byte;
  F304: TD;
  F308: Pointer;
  F30C: Pointer;
  constructor Create(AOwner: TObject);
end;
var dep_0051EB0C: TDC;
function dep_00705944: TObject;
implementation
procedure TS.dep_0089DD90(O: TObject); begin end;
constructor TD.dep_0051FCFC(A: Pointer; B: Integer); begin end;
constructor TP.Create(AOwner: TObject); begin end;
function dep_00705944: TObject; begin Result := nil; end;
constructor TX.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F308 := nil;
  F30C := F308;
  F304 := dep_0051EB0C.dep_0051FCFC(nil, 1);
  F304.dep_0089DD90(dep_00705944);
end;
end.
