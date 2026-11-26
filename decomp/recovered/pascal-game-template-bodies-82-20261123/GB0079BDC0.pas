unit GB0079BDC0;
interface
type
TE = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
end;
TL = class(TObject)
  function dep_0079AF38(I: Integer): TE;
  function dep_0079AF6C: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TL;
  function sub_0079BDC0(V: Integer): Integer;
end;
implementation
function TL.dep_0079AF38(I: Integer): TE; begin Result := nil; end;
function TL.dep_0079AF6C: Integer; begin Result := 0; end;
function TX.sub_0079BDC0(V: Integer): Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to F34.dep_0079AF6C - 1 do
    if F34.dep_0079AF38(I).F1C = V then
      Inc(Result);
end;
end.
