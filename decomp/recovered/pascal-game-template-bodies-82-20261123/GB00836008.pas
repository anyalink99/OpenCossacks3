unit GB00836008;
interface
type
TQ = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TObject;
end;
TS = class(TObject)
  procedure dep_0051535C(P: TObject);
end;
TQ2 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TS;
end;
TW = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  function dep_00836314: TW;
  function dep_00514A20: TQ2;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TQ2;
  Pad1: array[0..$2C-$10-1] of Byte;
  F2C: TW;
  procedure dep_00835DCC;
  procedure sub_00836008;
end;
implementation
procedure TS.dep_0051535C(P: TObject); begin end;
function TW.dep_00836314: TW; begin Result := nil; end;
function TW.dep_00514A20: TQ2; begin Result := nil; end;
procedure TX.dep_00835DCC; begin end;
procedure TX.sub_00836008;
var T: TQ2;
begin
  T := FC;
  if T <> nil then begin
    T.Destroy;
    FC := nil;
  end;
  if F2C.dep_00836314 <> nil then begin
    T := F2C.dep_00836314.dep_00514A20;
    FC := T;
    T.F18.dep_0051535C(F2C.F10);
    dep_00835DCC;
  end;
end;
end.
