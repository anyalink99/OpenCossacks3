//@TS.sub_00562544
unit GB00562544;
interface
type
TI = class(TObject)
  function dep_00561594(X, Y, A, B: Integer): Pointer;
end;
PIArr = ^TIArr;
TIArr = array[0..$FFFFF] of TI;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TS = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TObject;
  function sub_00562544(X, Y, A, B: Integer): Pointer;
end;
implementation
function TI.dep_00561594(X, Y, A, B: Integer): Pointer; begin Result := nil; end;
function TS.sub_00562544(X, Y, A, B: Integer): Pointer;
begin
  if TL(FC).FC > 0 then
    Result := TL(FC).F8^[0].dep_00561594(X, Y, A, B)
  else
    Result := nil;
end;
end.
