unit GB0056E090;
interface
type
TFn = function(A: Integer): Integer; stdcall;
PFn = ^TFn;
TC0056D748 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TB = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TObject;
end;
TA = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
end;
TX = class(TObject)
  function M(A: TA): Integer;
end;
function dep_005151E8(A: Integer): TB;
var dep_008FBF5C: PInteger;
implementation
function dep_005151E8(A: Integer): TB; begin Result := nil; end;
function TX.M(A: TA): Integer;
var B: TB;
begin
  B := dep_005151E8(A.F18);
  if (B <> nil) and (B.F14 is TC0056D748) then
    Result := TFn(dep_008FBF5C^ + 0)(TC0056D748(B.F14).F8)
  else Result := 0;
end;
end.
