unit GB00777D34;
interface
type
TB = class(TObject)
  F4: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TB;
end;
TC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad1: array[0..$118-$65-1] of Byte;
  F118: Single;
  Pad2: array[0..$15C-$11C-1] of Byte;
  F15C: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$11C-5] of Byte;
  F11C: TC;
  function dep_00777A30: TA;
  function sub_00777D34: Single;
end;
implementation
function TX.dep_00777A30: TA; begin Result := nil; end;
function TX.sub_00777D34: Single;
begin
  Result := dep_00777A30.FA0.F4;
  if F11C.F15C and F11C.F64 then
    Result := F11C.F118 * 2 + Result;
end;
end.
