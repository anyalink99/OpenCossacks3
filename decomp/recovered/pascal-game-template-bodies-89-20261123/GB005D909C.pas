unit GB005D909C;
//SYM TX.sub_005D909C
interface
type
TR = class(TObject) Pad0: array[0..$C-5] of Byte; FC: Integer; end;
TX = class(TObject)
  function dep_005D8FD8(P: Integer): TR;
  function dep_00425C6C: TR;
  function sub_005D909C(P: Integer): TR;
end;
implementation
function TX.dep_005D8FD8(P: Integer): TR; begin Result := nil; end;
function TX.dep_00425C6C: TR; begin Result := nil; end;
function TX.sub_005D909C(P: Integer): TR;
begin
  Result := dep_005D8FD8(P);
  if Result = nil then begin
    Result := dep_00425C6C;
    Result.FC := P;
  end;
end;
end.
