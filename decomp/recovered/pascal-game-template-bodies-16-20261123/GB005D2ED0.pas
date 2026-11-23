unit GB005D2ED0;
interface
type
TW005D2ED0_0 = class;
TV005D2ED0 = class;
TW005D2ED0_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_004C0710: Integer;
end;
TV005D2ED0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW005D2ED0_0;
  procedure dep_005D3018;
  procedure sub_005D2ED0;
end;
procedure dep_004B03B8(P0: Integer);
implementation
function TW005D2ED0_0.dep_004C0710: Integer;
begin Result := 0; end;
procedure TV005D2ED0.dep_005D3018;
begin end;
procedure dep_004B03B8(P0: Integer);
begin end;
procedure TV005D2ED0.sub_005D2ED0;
begin
  if F14.F8 <= 0 then Exit;
  dep_005D3018;
  dep_004B03B8(F14.dep_004C0710);
end;
end.
