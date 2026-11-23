unit GB0059B554;
interface
type
TV0059B554 = class;
TW0059B554_1 = class;
TV0059B554 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Integer;
  Pad1: array[0..95] of Byte;
  F104: AnsiString;
  F108: TW0059B554_1;
  procedure sub_0059B554(A: Integer);
end;
TW0059B554_1 = class(TObject)
  function dep_00870B20(const P0: AnsiString): Integer;
end;
implementation
function TW0059B554_1.dep_00870B20(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TV0059B554.sub_0059B554(A: Integer);
begin
  F108 := TW0059B554_1(A);
  if F108 <> nil then begin
FA0 := F108.dep_00870B20(F104);
Exit;
end;
  FA0 := 0;
end;
end.
