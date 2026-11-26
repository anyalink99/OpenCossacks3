//@TS.sub_00534C80
unit GB00534C80;
interface
type
TC = class(TObject)
  function dep_0052D280: Boolean;
end;
TS = class(TObject)
  Pad: array[0..$20-5] of Byte;
  F20: TC;
  function dep_0052F560: Pointer;
  function sub_00534C80: Boolean;
end;
function dep_0051D4F0(P: Pointer): Pointer;
implementation
function TC.dep_0052D280: Boolean; begin Result := False; end;
function TS.dep_0052F560: Pointer; begin Result := nil; end;
function dep_0051D4F0(P: Pointer): Pointer; begin Result := nil; end;
function TS.sub_00534C80: Boolean;
begin
  Result := False;
  if (dep_0052F560 <> nil) and (dep_0051D4F0(dep_0052F560) <> nil) and F20.dep_0052D280 then
    Result := True;
end;
end.
