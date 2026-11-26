unit GB005D77D0;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: Integer;
  Pad1: array[0..$E4-$CC-1] of Byte;
  FE4: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TA;
  function dep_005D7808(P: Integer): TI;
  function dep_00425C6C: TI;
  function sub_005D77D0(P: Integer): TI;
end;
implementation
function TX.dep_005D7808(P: Integer): TI; begin Result := nil; end;
function TX.dep_00425C6C: TI; begin Result := nil; end;
function TX.sub_005D77D0(P: Integer): TI;
begin
  Result := dep_005D7808(P);
  if Result = nil then begin
    Result := dep_00425C6C;
    Result.F14 := P;
  end;
  Result.FC := F18.FC8;
  Result.F10 := F18.FE4;
end;
end.
