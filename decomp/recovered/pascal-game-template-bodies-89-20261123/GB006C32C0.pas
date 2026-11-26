unit GB006C32C0;
interface
type
TA = class(TObject)
  function dep_00864238(X: Integer): Single;
end;
TOb = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TA;
end;
TX = class(TObject)
  function sub_006C32C0(A, B, X: Integer): Single;
end;
function dep_00705944: TOb;
implementation
function TA.dep_00864238(X: Integer): Single; begin Result := 0; end;
function dep_00705944: TOb; begin Result := nil; end;
function TX.sub_006C32C0(A, B, X: Integer): Single;
begin
  Result := dep_00705944.F50.dep_00864238(X);
end;
end.
