unit GB00889030;
interface
type
TV00889030 = class;
TW00889030_1 = class;
TV00889030 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: TW00889030_1;
  Pad1: array[0..15] of Byte;
  F50: Boolean;
  procedure dep_00890850;
  procedure sub_00889030;
end;
TW00889030_1 = class(TObject)
  function dep_00888F00: Integer;
end;
implementation
procedure TV00889030.dep_00890850;
begin end;
function TW00889030_1.dep_00888F00: Integer;
begin Result := 0; end;
procedure TV00889030.sub_00889030;
begin
  dep_00890850;
  if not F50 then Exit;
  if F3C.dep_00888F00 <> 0 then Exit;
  Self.Free;
end;
end.
