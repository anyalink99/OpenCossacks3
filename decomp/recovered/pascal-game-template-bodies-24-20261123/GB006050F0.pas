unit GB006050F0;
interface
type
TV006050F0 = class;
TW006050F0_1 = class;
TV006050F0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW006050F0_1;
  Pad1: array[0..63] of Byte;
  F58: Integer;
  procedure dep_0060500C(P0: Integer);
  function sub_006050F0: Integer;
end;
TW006050F0_1 = class(TObject)
  function dep_00425DDC: Integer;
end;
implementation
procedure TV006050F0.dep_0060500C(P0: Integer);
begin end;
function TW006050F0_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TV006050F0.sub_006050F0: Integer;
var L0: Integer;
begin
  L0 := F58;
  if F14.dep_00425DDC <> 0 then begin
F58 := (F58 - 1);
if F58 < 0 then begin
F58 := 0;
end else begin
dep_0060500C(F58);
end;
L0 := F58;
end;
  Result := L0;
end;
end.
