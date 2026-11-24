unit GB0058B434;
interface
type
TV0058B434 = class;
TW0058B434_1 = class;
TV0058B434 = class(TObject)
  Pad0: array[0..20] of Byte;
  F19: Boolean;
  Pad1: array[0..9] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: TW0058B434_1;
  procedure dep_0058B6AC(P0: Integer);
  function dep_00425DDC: Integer;
  procedure dep_00425D38;
  procedure dep_0058B7F0(P0: Integer);
  procedure sub_0058B434;
end;
TW0058B434_1 = class(TObject)
  function dep_00872EE0: Word;
end;
implementation
procedure TV0058B434.dep_0058B6AC(P0: Integer);
begin end;
function TV0058B434.dep_00425DDC: Integer;
begin Result := 0; end;
procedure TV0058B434.dep_00425D38;
begin end;
procedure TV0058B434.dep_0058B7F0(P0: Integer);
begin end;
function TW0058B434_1.dep_00872EE0: Word;
begin Result := 0; end;
procedure TV0058B434.sub_0058B434;
begin
  if not F19 then Exit;
  if F2C = nil then Exit;
  if (F2C.dep_00872EE0 > F24) or (F2C.dep_00872EE0 < F28) then begin
dep_0058B6AC(1);
end else begin
if (F2C.dep_00872EE0 > (F28 + 1)) and (dep_00425DDC > 0) then begin
dep_00425D38;
end else begin
dep_0058B7F0(1);
end;
end;
end;
end.
