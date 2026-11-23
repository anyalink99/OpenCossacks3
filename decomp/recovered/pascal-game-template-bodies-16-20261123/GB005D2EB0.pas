unit GB005D2EB0;
interface
type
TW005D2EB0_0 = class;
TV005D2EB0 = class;
TW005D2EB0_2 = class;
TW005D2EB0_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C0710;
end;
TV005D2EB0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW005D2EB0_0;
  Pad1: array[0..27] of Byte;
  F30: TW005D2EB0_2;
  procedure sub_005D2EB0;
end;
TW005D2EB0_2 = class(TObject)
  function dep_004C0710: Integer;
end;
procedure dep_004B03B8(P0: Integer);
implementation
procedure TW005D2EB0_0.dep_004C0710;
begin end;
function TW005D2EB0_2.dep_004C0710: Integer;
begin Result := 0; end;
procedure dep_004B03B8(P0: Integer);
begin end;
procedure TV005D2EB0.sub_005D2EB0;
begin
  if F10.F8 <= 0 then Exit;
  F10.dep_004C0710;
  dep_004B03B8(F30.dep_004C0710);
end;
end.
