//@TS.sub_00742EA0
unit GB00742EA0;
interface
type
TS = class(TObject)
  Pad: array[0..$130-5] of Byte;
  F130: Boolean;
  Pad2: array[$131..$14B] of Byte;
  F14C: Byte;
  procedure dep_007445E8;
  procedure dep_00742EC8;
  function sub_00742EA0: Boolean;
end;
implementation
procedure TS.dep_007445E8; begin end;
procedure TS.dep_00742EC8; begin end;
function TS.sub_00742EA0: Boolean;
begin
  Result := False;
  if F130 then begin
    dep_007445E8;
    dep_00742EC8;
    Result := F14C <> 0;
  end;
end;
end.
