unit GB00745268;
interface
type
TL = class(TObject)
  function dep_00425DDC: Integer;
end;
T34 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TL;
  function dep_0074A008(I: Integer): Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: T34;
  function sub_00745268: Pointer;
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function T34.dep_0074A008(I: Integer): Pointer; begin Result := nil; end;
function TX.sub_00745268: Pointer;
begin
  if F34.F1C.dep_00425DDC > 0 then
    Result := F34.dep_0074A008(F34.F1C.dep_00425DDC - 1)
  else Result := nil;
end;
end.
