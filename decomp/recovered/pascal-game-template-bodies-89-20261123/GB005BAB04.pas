//@TS.sub_005BAB04
unit GB005BAB04;
interface
type
TI = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
end;
TS = class(TObject)
  function dep_005BAB34: Integer;
  function dep_005BAAE0(I: Integer): TI;
  function sub_005BAB04(X: Integer): TI;
end;
implementation
function TS.dep_005BAB34: Integer; begin Result := 0; end;
function TS.dep_005BAAE0(I: Integer): TI; begin Result := nil; end;
function TS.sub_005BAB04(X: Integer): TI;
var I: Integer;
begin
  for I := dep_005BAB34 - 1 downto 0 do begin
    Result := dep_005BAAE0(I);
    if Result.F10 = X then Exit;
  end;
  Result := nil;
end;
end.
