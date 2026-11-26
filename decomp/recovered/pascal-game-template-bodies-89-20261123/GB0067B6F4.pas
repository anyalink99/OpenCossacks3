unit GB0067B6F4;
interface
type
TB = class(TObject)
  procedure dep_00770AF0(X: Integer);
end;
TA = class(TObject)
  function dep_00710248: TB;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
TX = class(TObject)
  function sub_0067B6F4(A, B, X: Integer): Integer;
end;
function dep_00705944: TOb;
implementation
procedure TB.dep_00770AF0(X: Integer); begin end;
function TA.dep_00710248: TB; begin Result := nil; end;
function dep_00705944: TOb; begin Result := nil; end;
function TX.sub_0067B6F4(A, B, X: Integer): Integer;
begin
  dep_00705944.F4C.dep_00710248.dep_00770AF0(X);
end;
end.
