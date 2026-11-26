unit GB00864A88;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Byte;
  F12: TS;
  function dep_00864A80: Boolean;
  procedure sub_00864A88(Value: Boolean);
end;
implementation
function TX.dep_00864A80: Boolean; begin Result := False; end;
procedure TX.sub_00864A88(Value: Boolean);
begin
  if Value <> dep_00864A80 then begin
    if Value then F12 := F12 + [e5] else F12 := F12 - [e5];
    F11 := 0;
  end;
end;
end.
