unit GB0087780C;
//va=87780C
//size=137
//sym=TX.Create
//keep=@TX.Create
//kc=["TC008749C8"]
//binds={"GB0087780C.TP.Create": 8981836}
interface
type
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
end;
TC008749C8 = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: TQ;
end;
TOw = class(TObject)
  function dep_Dyn: TObject; dynamic;
end;
TD004E6CF0 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Pointer;
  F14: TObject;
  constructor dep_004E9988(A: TObject);
  procedure dep_004E9A58(var Q: Integer);
end;
TD004E6CF0C = class of TD004E6CF0;
TP = class(TObject)
  constructor Create(AOwner: TOw);
end;
TX = class(TP)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TD004E6CF0;
  constructor Create(AOwner: TOw);
end;
var dep_004E6CA4: TD004E6CF0C;
procedure dep_00877904;
implementation
function TOw.dep_Dyn: TObject; begin Result := nil; end;
constructor TD004E6CF0.dep_004E9988(A: TObject); begin end;
procedure TD004E6CF0.dep_004E9A58(var Q: Integer); begin end;
constructor TP.Create(AOwner: TOw); begin end;
procedure dep_00877904; begin end;
constructor TX.Create(AOwner: TOw);
begin
  inherited Create(AOwner);
  F1C := dep_004E6CA4.dep_004E9988(Self);
  F1C.dep_004E9A58((AOwner.dep_Dyn as TC008749C8).FE8.F18);
  F1C.F14 := Self;
  F1C.F10 := @dep_00877904;
end;
end.
