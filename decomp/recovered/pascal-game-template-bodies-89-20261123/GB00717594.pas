unit GB00717594;
interface
type
TA = class(TObject)
  function dep_0073C328: Boolean;
end;
TB = class(TObject)
  function dep_007424B8: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TA;
  F68: TB;
  Pad1: array[0..$74-$6C-1] of Byte;
  F74: Byte;
  function sub_00717594: Boolean;
end;
implementation
function TA.dep_0073C328: Boolean; begin Result := False; end;
function TB.dep_007424B8: Boolean; begin Result := False; end;
function TX.sub_00717594: Boolean;
begin
  if F74 = 2 then begin Result := F68.dep_007424B8; Exit; end
  else if F74 = 1 then Result := F64.dep_0073C328
  else Result := False;
end;
end.
