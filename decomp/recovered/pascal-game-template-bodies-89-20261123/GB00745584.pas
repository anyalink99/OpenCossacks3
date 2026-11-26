//@TS.sub_00745584
unit GB00745584;
interface
type
TQ = class(TObject)
  function dep_0078E3F4(A: Integer): Pointer;
end;
TR = class(TObject)
  function dep_0078F90C(A: Integer): TQ;
end;
TC = class(TObject)
  Pad: array[0..$14-5] of Byte;
  F14: Integer;
end;
TP = class(TObject)
  Pad: array[0..$2C-5] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: TC;
end;
TS = class(TObject)
  Pad: array[0..$28-5] of Byte;
  F28: TR;
  function sub_00745584(P: TP): Pointer;
end;
implementation
function TQ.dep_0078E3F4(A: Integer): Pointer; begin Result := nil; end;
function TR.dep_0078F90C(A: Integer): TQ; begin Result := nil; end;
function TS.sub_00745584(P: TP): Pointer;
var Q: TQ;
begin
  if P = nil then begin
    Result := nil;
    Exit;
  end;
  Q := F28.dep_0078F90C(P.F3C.F14);
  if Q = nil then Result := nil else Result := Q.dep_0078E3F4(P.F2C);
end;
end.
