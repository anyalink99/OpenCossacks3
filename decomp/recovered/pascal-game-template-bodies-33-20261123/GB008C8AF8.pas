unit GB008C8AF8;
{$G+}
interface
uses GC008C8AF8;
type
TV008C8AF8 = class;
TW008C8AF8_1 = class;
TW008C8AF8_2 = class;
TV008C8AF8 = class(TObject)
  Pad0: array[0..751] of Byte;
  F2F4: Byte;
  Pad1: array[0..538] of Byte;
  F510: Integer;
  procedure sub_008C8AF8;
end;
TW008C8AF8_1 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW008C8AF8_2;
end;
TW008C8AF8_2 = class(TObject)

end;
function dep_008C1740: Integer;
procedure dep_008C1940(P0: Integer; P1: Integer);
procedure dep_00478FCC(P0: Integer);
procedure dep_00479174(P0: Integer);
implementation
var
  dep_00900034: TW008C8AF8_1 absolute GC008C8AF8.dep_00900034;
function dep_008C1740: Integer;
begin Result := 0; end;
procedure dep_008C1940(P0: Integer; P1: Integer);
begin end;
procedure dep_00478FCC(P0: Integer);
begin end;
procedure dep_00479174(P0: Integer);
begin end;
procedure TV008C8AF8.sub_008C8AF8;
begin
  if F510 = 0 then Exit;
  dep_008C1940(dep_008C1740, F510);
  if ((F2F4 and 8) <> 0) and (TObject(dep_00900034.F44) <> Self) then begin
dep_00478FCC(dep_008C1740);
dep_00479174(dep_008C1740);
end else begin
dep_00479174(dep_008C1740);
end;
end;
end.
