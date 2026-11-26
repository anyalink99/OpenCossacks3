//@TS.sub_00571F80
//keepcls TC00422C80
unit GB00571F80;
interface
type
TC00422C80 = class(TObject)
  function v0: Pointer; virtual;
end;
TS = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: TObject;
  function sub_00571F80: Pointer;
end;
implementation
function TC00422C80.v0: Pointer; begin Result := nil; end;
function TS.sub_00571F80: Pointer;
begin
  if (F10 <> nil) and (F10 is TC00422C80) then
    Result := TC00422C80(F10).v0
  else
    Result := nil;
end;
end.
