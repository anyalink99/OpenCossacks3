//@TS.sub_00864A44
unit GB00864A44;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
TS = class(TObject)
  Pad: array[0..$11-5] of Byte;
  F11: Byte;
  F12: TES;
  function dep_00864A3C: Boolean;
  procedure sub_00864A44(B: Boolean);
end;
implementation
function TS.dep_00864A3C: Boolean; begin Result := False; end;
procedure TS.sub_00864A44(B: Boolean);
begin
  if B <> dep_00864A3C then begin
    if B then F12 := F12 + [e6] else F12 := F12 - [e6];
    F11 := 0;
  end;
end;
end.
