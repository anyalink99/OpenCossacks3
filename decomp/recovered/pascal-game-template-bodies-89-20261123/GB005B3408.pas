unit GB005B3408;
//SYM TX.sub_005B3408
interface
type
TR = class(TObject) Pad0: array[0..$10-5] of Byte; F10: Integer; end;
TX = class(TObject)
  function dep_005B35D8(P: Integer): TR;
  function dep_005B3428: TR;
  function sub_005B3408(P: Integer): TR;
end;
implementation
function TX.dep_005B35D8(P: Integer): TR; begin Result := nil; end;
function TX.dep_005B3428: TR; begin Result := nil; end;
function TX.sub_005B3408(P: Integer): TR;
begin
  Result := dep_005B35D8(P);
  if Result = nil then begin
    Result := dep_005B3428;
    Result.F10 := P;
  end;
end;
end.
