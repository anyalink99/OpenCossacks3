//@TS.sub_005D8FD8
unit GB005D8FD8;
interface
type
TI = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
end;
TS = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(I: Integer): TI;
  function sub_005D8FD8(X: Integer): TI;
end;
implementation
function TS.dep_00425DDC: Integer; begin Result := 0; end;
function TS.dep_00425DE4(I: Integer): TI; begin Result := nil; end;
function TS.sub_005D8FD8(X: Integer): TI;
var I: Integer;
begin
  for I := dep_00425DDC - 1 downto 0 do begin
    Result := dep_00425DE4(I);
    if Result.FC = X then Exit;
  end;
  Result := nil;
end;
end.
