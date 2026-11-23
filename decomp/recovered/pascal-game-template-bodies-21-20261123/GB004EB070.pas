unit GB004EB070;
interface
type
TW004EB070_0 = class;
TV004EB070 = class;
TW004EB070_2 = class;
TW004EB070_0 = class(TObject)
  Pad0: array[0..151] of Byte;
  F9C: Integer;
  procedure dep_0088E78C(P0: TObject; P1: Byte);
end;
TV004EB070 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW004EB070_2;
  Pad1: array[0..3] of Byte;
  F30: TW004EB070_0;
  F34: Byte;
  F35: Boolean;
  function sub_004EB070: Integer;
end;
TW004EB070_2 = class(TObject)
  function dep_004C3618: Boolean;
end;
implementation
procedure TW004EB070_0.dep_0088E78C(P0: TObject; P1: Byte);
begin end;
function TW004EB070_2.dep_004C3618: Boolean;
begin Result := False; end;
function TV004EB070.sub_004EB070: Integer;
begin
  if (F30.F9C = 0) and (F28 <> nil) then begin
if F28.dep_004C3618 then begin
F30.dep_0088E78C(F28, F34);
end else begin
if not F35 then begin
F35 := True;
end;
end;
end;
  Result := Integer(F30);
end;
end.
