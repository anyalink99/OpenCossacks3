unit GB0057A040;
interface
type
TV0057A040 = class;
TW0057A040_1 = class;
TV0057A040 = class(TObject)
  Pad0: array[0..515] of Byte;
  F208: TW0057A040_1;
  Pad1: array[0..3] of Byte;
  F210: Integer;
  function dep_00492324: Integer;
  procedure dep_0048F6C0;
  procedure sub_0057A040;
end;
TW0057A040_1 = class(TObject)
  procedure dep_004D12D8;
end;
procedure dep_00408CFC(P0: Integer; P1: Integer); stdcall;
implementation
function TV0057A040.dep_00492324: Integer;
begin Result := 0; end;
procedure TV0057A040.dep_0048F6C0;
begin end;
procedure TW0057A040_1.dep_004D12D8;
begin end;
procedure dep_00408CFC(P0: Integer; P1: Integer); stdcall;
begin end;
procedure TV0057A040.sub_0057A040;
begin
  if F208 <> nil then begin
F208.dep_004D12D8;
end;
  if F210 <> 0 then begin
dep_00408CFC(dep_00492324, F210);
F210 := 0;
end;
  dep_0048F6C0;
end;
end.
