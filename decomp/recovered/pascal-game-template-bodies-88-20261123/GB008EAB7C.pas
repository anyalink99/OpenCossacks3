unit GB008EAB7C;
interface
type
TZ = class(TObject)
end;
TY2 = class(TObject)
  function dep_008959F8(const S: AnsiString): TZ;
end;
TY = class(TObject)
  function dep_008E9020: TY2;
end;
TX = class(TObject)
  Pad0: array[0..$368-5] of Byte;
  F368: TY;
  Pad1: array[0..3] of Byte;
  F370: Boolean;
  procedure dep_008EA7C0(Z: TZ);
  procedure dep_008EA4C0;
  procedure sub_008EAB7C;
end;
implementation
function TY2.dep_008959F8(const S: AnsiString): TZ; begin Result := nil; end;
function TY.dep_008E9020: TY2; begin Result := nil; end;
procedure TX.dep_008EA7C0(Z: TZ); begin end;
procedure TX.dep_008EA4C0; begin end;
procedure TX.sub_008EAB7C;
begin
  dep_008EA7C0(F368.dep_008E9020.dep_008959F8('SpeedButtonHigh'));
  dep_008EA4C0;
  F370 := True;
end;
end.
